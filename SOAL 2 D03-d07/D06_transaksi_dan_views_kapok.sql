-- =====================================================================
-- D06_transaksi_dan_views_kapok.sql
-- Tujuan : Demonstrasi SAVEPOINT, ROLLBACK, COMMIT (sebelum-sesudah)
--          + Simple, Join, Aggregate, Updatable, WITH CHECK OPTION,
--            WITH READ ONLY, dan DROP VIEW
-- =====================================================================

SET SERVEROUTPUT ON;

-- ---------------------------------------------------------------------
-- BAGIAN A: TRANSAKSI (COMMIT, SAVEPOINT, ROLLBACK) & BUKTI SEBELUM-SESUDAH
-- ---------------------------------------------------------------------

-- A.1 KONDISI SEBELUM TRANSAKSI (workspace_id = 2)
SELECT task_id, title, status, priority
FROM TASKS
WHERE workspace_id = 2
ORDER BY task_id;

-- A.2 Mulai transaksi: tambah 1 tugas valid lalu pasang SAVEPOINT
INSERT INTO TASKS (workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at)
VALUES (2, 4, 'Koordinasi konsumsi panitia', 'Hitung estimasi snack peserta seminar.', 'To Do', 'Medium', 4, TRUNC(SYSDATE) + 12, TRUNC(SYSDATE));

SAVEPOINT sp_setelah_insert_task;

-- Simulasi perubahan keliru: ubah task 9 ke Done & hapus task 11
UPDATE TASKS SET status = 'Done' WHERE task_id = 9;
DELETE FROM TASKS WHERE task_id = 11;

-- Cek KONDISI SEMENTARA (task 9 jadi Done, task 11 terhapus, tugas konsumsi muncul)
SELECT task_id, title, status, priority
FROM TASKS
WHERE workspace_id = 2
ORDER BY task_id;

-- Batalkan hanya perubahan sesudah SAVEPOINT
ROLLBACK TO sp_setelah_insert_task;

-- Simpan permanen tugas konsumsi yang valid
COMMIT;

-- A.3 KONDISI SESUDAH COMMIT (task 9 tetap To Do, task 11 kembali utuh, tugas konsumsi tersimpan)
SELECT task_id, title, status, priority
FROM TASKS
WHERE workspace_id = 2
ORDER BY task_id;

-- A.4 Demo ROLLBACK penuh (insert batal)
INSERT INTO TASKS (workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at)
VALUES (2, 4, 'Tugas Batal Rollback', 'Harus hilang setelah ROLLBACK penuh.', 'To Do', 'Low', 6, TRUNC(SYSDATE) + 8, TRUNC(SYSDATE));

SELECT task_id, title FROM TASKS WHERE title = 'Tugas Batal Rollback';

ROLLBACK;

-- Bukti setelah ROLLBACK penuh (0 rows)
SELECT task_id, title FROM TASKS WHERE title = 'Tugas Batal Rollback';

-- ---------------------------------------------------------------------
-- BAGIAN B: IMPLEMENTASI & PENGUJIAN VIEW
-- ---------------------------------------------------------------------

-- B.1 Simple VIEW (1 tabel dasar)
CREATE OR REPLACE VIEW v_high_priority_tasks AS
SELECT task_id, workspace_id, title, status, assigned_to, due_date
FROM TASKS
WHERE priority = 'High';

SELECT * FROM v_high_priority_tasks ORDER BY due_date;

-- B.2 Join VIEW (multi-tabel)
CREATE OR REPLACE VIEW v_workspace_task_detail AS
SELECT
    w.workspace_id,
    w.title AS nama_workspace,
    m.title AS nama_milestone,
    t.task_id,
    t.title AS judul_tugas,
    t.status,
    t.priority,
    NVL(u.full_name, 'Belum Ditugaskan') AS penanggung_jawab,
    t.due_date
FROM WORKSPACES w
JOIN TASKS t
    ON t.workspace_id = w.workspace_id
LEFT JOIN MILESTONES m
    ON m.milestone_id = t.milestone_id
LEFT JOIN USERS u
    ON u.user_id = t.assigned_to;

SELECT * FROM v_workspace_task_detail ORDER BY workspace_id, task_id;

-- B.3 Aggregate VIEW (GROUP BY + fungsi agregat)
CREATE OR REPLACE VIEW v_workspace_progress AS
SELECT
    w.workspace_id,
    w.title AS nama_workspace,
    COUNT(t.task_id) AS total_tugas,
    COUNT(CASE WHEN t.status = 'To Do'       THEN 1 END) AS todo_count,
    COUNT(CASE WHEN t.status = 'In Progress' THEN 1 END) AS in_progress_count,
    COUNT(CASE WHEN t.status = 'Done'        THEN 1 END) AS done_count,
    NVL(
        ROUND(
            COUNT(CASE WHEN t.status = 'Done' THEN 1 END) * 100.0
            / NULLIF(COUNT(t.task_id), 0),
            2
        ),
        0
    ) AS persen_selesai
FROM WORKSPACES w
LEFT JOIN TASKS t
    ON t.workspace_id = w.workspace_id
GROUP BY w.workspace_id, w.title;

SELECT * FROM v_workspace_progress ORDER BY workspace_id;

-- B.4 Updatable VIEW dengan WITH CHECK OPTION
CREATE OR REPLACE VIEW v_active_todo_tasks AS
SELECT task_id, workspace_id, title, status, priority, due_date
FROM TASKS
WHERE status = 'To Do'
WITH CHECK OPTION CONSTRAINT ck_v_todo_only;

-- Uji POSITIF updatable VIEW (priority boleh diubah selama status tetap 'To Do')
UPDATE v_active_todo_tasks
SET priority = 'High'
WHERE task_id = 10;

SELECT task_id, title, status, priority
FROM v_active_todo_tasks
WHERE task_id = 10;

-- Kembalikan ke nilai seed agar kondisi data konsisten
ROLLBACK;

-- Uji NEGATIF WITH CHECK OPTION (akan memicu ORA-01402)
-- Jika ingin screenshot error mentah di SQL Developer, jalankan baris di bawah tanpa komentar:
-- UPDATE v_active_todo_tasks SET status = 'Done' WHERE task_id = 10;
BEGIN
    UPDATE v_active_todo_tasks
    SET status = 'Done'
    WHERE task_id = 10;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Uji Negatif WITH CHECK OPTION tertangkap -> ' || SQLERRM);
END;
/

-- B.5 Read-Only VIEW (WITH READ ONLY)
CREATE OR REPLACE VIEW v_my_active_tasks_ro AS
SELECT
    t.task_id,
    w.title AS nama_workspace,
    t.title AS judul_tugas,
    t.status,
    t.priority,
    t.due_date,
    NVL(u.full_name, 'Belum Ditugaskan') AS penanggung_jawab
FROM TASKS t
JOIN WORKSPACES w
    ON w.workspace_id = t.workspace_id
LEFT JOIN USERS u
    ON u.user_id = t.assigned_to
WHERE t.status <> 'Done'
WITH READ ONLY;

SELECT * FROM v_my_active_tasks_ro ORDER BY due_date;

-- Uji NEGATIF WITH READ ONLY (akan memicu ORA-42399 / ORA-01733)
-- Untuk screenshot error mentah: DELETE FROM v_my_active_tasks_ro WHERE task_id = 4;
BEGIN
    DELETE FROM v_my_active_tasks_ro
    WHERE task_id = 4;
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('Uji Negatif WITH READ ONLY tertangkap -> ' || SQLERRM);
END;
/

-- B.6 Demonstrasi DROP VIEW
CREATE OR REPLACE VIEW v_temp_milestone_check AS
SELECT milestone_id, workspace_id, title, status
FROM MILESTONES;

SELECT view_name FROM user_views WHERE view_name = 'V_TEMP_MILESTONE_CHECK';

DROP VIEW v_temp_milestone_check;

-- Verifikasi view sementara sudah terhapus (0 rows)
SELECT view_name FROM user_views WHERE view_name = 'V_TEMP_MILESTONE_CHECK';
