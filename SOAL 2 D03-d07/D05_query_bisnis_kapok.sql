-- =====================================================================
-- D05_query_bisnis_kapok.sql
-- Tujuan : Portofolio DQL (JOIN, GROUP BY, HAVING, subquery)
--          menjawab 5 pertanyaan bisnis utama (KI-01 s.d. KI-05) + Audit (KI-06)
-- =====================================================================

-- QB-01 (KI-01): Jumlah tugas per status & persentase progres tiap ruang kerja
SELECT
    w.workspace_id,
    w.title AS nama_workspace,
    COUNT(t.task_id) AS total_tugas,
    COUNT(CASE WHEN t.status = 'To Do'       THEN 1 END) AS jml_todo,
    COUNT(CASE WHEN t.status = 'In Progress' THEN 1 END) AS jml_in_progress,
    COUNT(CASE WHEN t.status = 'Done'        THEN 1 END) AS jml_done,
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
GROUP BY w.workspace_id, w.title
ORDER BY persen_selesai DESC, w.workspace_id;

-- QB-02 (KI-02): Ruang kerja berisiko keterlambatan (persentase selesai < 60%)
-- Memakai CTE milestone_summary untuk mencegah fan-out duplikasi baris join
WITH milestone_summary AS (
    SELECT
        workspace_id,
        COUNT(*) AS total_milestone,
        COUNT(CASE WHEN status = 'Achieved' THEN 1 END) AS milestone_tercapai
    FROM MILESTONES
    GROUP BY workspace_id
)
SELECT
    w.workspace_id,
    w.title AS nama_workspace,
    NVL(MAX(ms.milestone_tercapai), 0) || '/' || NVL(MAX(ms.total_milestone), 0) AS progres_milestone,
    COUNT(t.task_id) AS total_tugas,
    COUNT(CASE WHEN t.status = 'Done' THEN 1 END) AS tugas_selesai,
    ROUND(
        COUNT(CASE WHEN t.status = 'Done' THEN 1 END) * 100.0
        / NULLIF(COUNT(t.task_id), 0),
        2
    ) AS persen_selesai
FROM WORKSPACES w
LEFT JOIN milestone_summary ms
    ON ms.workspace_id = w.workspace_id
LEFT JOIN TASKS t
    ON t.workspace_id = w.workspace_id
GROUP BY w.workspace_id, w.title
HAVING COUNT(t.task_id) > 0
   AND (COUNT(CASE WHEN t.status = 'Done' THEN 1 END) * 100.0 / COUNT(t.task_id)) < 60
ORDER BY persen_selesai ASC;

-- QB-03 (KI-03): Tugas aktif yang melewati atau mendekati tenggat (<= 7 hari ke depan)
SELECT
    t.task_id,
    w.title AS nama_workspace,
    t.title AS judul_tugas,
    NVL(u.full_name, 'Belum Ditugaskan') AS penanggung_jawab,
    t.status,
    t.priority,
    TO_CHAR(t.due_date, 'YYYY-MM-DD') AS tenggat,
    TRUNC(t.due_date) - TRUNC(SYSDATE) AS sisa_hari,
    CASE
        WHEN t.due_date < TRUNC(SYSDATE) THEN 'TERLAMBAT'
        WHEN t.due_date <= TRUNC(SYSDATE) + 3 THEN 'KRITIS'
        ELSE 'SEGERA'
    END AS status_tenggat
FROM TASKS t
JOIN WORKSPACES w
    ON w.workspace_id = t.workspace_id
LEFT JOIN USERS u
    ON u.user_id = t.assigned_to
WHERE t.status <> 'Done'
  AND t.due_date <= TRUNC(SYSDATE) + 7
ORDER BY t.due_date ASC, t.priority DESC;

-- QB-04A (KI-04): Anggota workspace yang BELUM memiliki penugasan tugas sama sekali (NOT EXISTS)
SELECT
    w.title AS nama_workspace,
    u.user_id,
    u.full_name AS nama_anggota,
    wm.role AS peran
FROM WORKSPACE_MEMBERS wm
JOIN WORKSPACES w
    ON w.workspace_id = wm.workspace_id
JOIN USERS u
    ON u.user_id = wm.user_id
WHERE NOT EXISTS (
    SELECT 1
    FROM TASKS t
    WHERE t.workspace_id = wm.workspace_id
      AND t.assigned_to  = wm.user_id
)
ORDER BY w.title, u.full_name;

-- QB-04B (KI-04): Anggota workspace yang belum menyelesaikan satu pun tugas (NOT EXISTS)
SELECT
    w.title AS nama_workspace,
    u.user_id,
    u.full_name AS nama_anggota,
    wm.role AS peran
FROM WORKSPACE_MEMBERS wm
JOIN WORKSPACES w
    ON w.workspace_id = wm.workspace_id
JOIN USERS u
    ON u.user_id = wm.user_id
WHERE NOT EXISTS (
    SELECT 1
    FROM TASKS t
    WHERE t.workspace_id = wm.workspace_id
      AND t.assigned_to  = wm.user_id
      AND t.status       = 'Done'
)
ORDER BY w.title, u.full_name;

-- QB-05 (KI-05): Anggota dengan jumlah tugas selesai di atas rata-rata seluruh pengguna
SELECT
    u.user_id,
    u.full_name AS nama_anggota,
    COUNT(CASE WHEN t.status = 'Done' THEN 1 END) AS total_selesai
FROM USERS u
LEFT JOIN TASKS t
    ON t.assigned_to = u.user_id
GROUP BY u.user_id, u.full_name
HAVING COUNT(CASE WHEN t.status = 'Done' THEN 1 END) > (
    SELECT AVG(done_per_user)
    FROM (
        SELECT
            u2.user_id,
            COUNT(CASE WHEN t2.status = 'Done' THEN 1 END) AS done_per_user
        FROM USERS u2
        LEFT JOIN TASKS t2
            ON t2.assigned_to = u2.user_id
        GROUP BY u2.user_id
    )
)
ORDER BY total_selesai DESC, u.full_name;

-- QB-06 (KI-06): Riwayat audit perubahan status dan pengalihan penanggung jawab tugas
SELECT
    l.log_id,
    l.task_id,
    l.action_type,
    l.old_status,
    l.new_status,
    NVL(u_old.full_name, '-') AS pj_lama,
    NVL(u_new.full_name, '-') AS pj_baru,
    l.changed_by,
    TO_CHAR(l.changed_at, 'YYYY-MM-DD HH24:MI:SS') AS waktu_ubah
FROM TASK_STATUS_LOG l
LEFT JOIN USERS u_old
    ON u_old.user_id = l.old_assigned_to
LEFT JOIN USERS u_new
    ON u_new.user_id = l.new_assigned_to
ORDER BY l.changed_at DESC, l.log_id DESC;
