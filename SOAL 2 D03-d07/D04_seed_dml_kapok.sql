-- =====================================================================
-- D04_seed_dml_kapok.sql (Revisi)
-- Tujuan : Seed data sintetis KAPOK + demonstrasi DML (INSERT/UPDATE/DELETE)
-- Urutan : Jalankan UTUH (F5 / Run Script) tepat sesudah D03_ddl_kapok.sql
-- Catatan: Semua nama, email (.example), dan hash bersifat sintetis
-- =====================================================================

SET DEFINE OFF;
SET SERVEROUTPUT ON;

PROMPT === 1. Seed USERS (8 baris) ===
INSERT INTO USERS (user_id, full_name, email, password_hash, created_at) VALUES (1, 'Rina Pratama',  'rina.pratama@kapok.example',  'hash_demo_01_non_real', TRUNC(SYSDATE) - 40);
INSERT INTO USERS (user_id, full_name, email, password_hash, created_at) VALUES (2, 'Budi Santoso',  'budi.santoso@kapok.example',  'hash_demo_02_non_real', TRUNC(SYSDATE) - 38);
INSERT INTO USERS (user_id, full_name, email, password_hash, created_at) VALUES (3, 'Siti Rahma',    'siti.rahma@kapok.example',    'hash_demo_03_non_real', TRUNC(SYSDATE) - 36);
INSERT INTO USERS (user_id, full_name, email, password_hash, created_at) VALUES (4, 'Dimas Aditya',  'dimas.aditya@kapok.example',  'hash_demo_04_non_real', TRUNC(SYSDATE) - 34);
INSERT INTO USERS (user_id, full_name, email, password_hash, created_at) VALUES (5, 'Nadia Putri',   'nadia.putri@kapok.example',   'hash_demo_05_non_real', TRUNC(SYSDATE) - 32);
INSERT INTO USERS (user_id, full_name, email, password_hash, created_at) VALUES (6, 'Fajar Nugroho', 'fajar.nugroho@kapok.example', 'hash_demo_06_non_real', TRUNC(SYSDATE) - 30);
INSERT INTO USERS (user_id, full_name, email, password_hash, created_at) VALUES (7, 'Tari Kusuma',   'tari.kusuma@kapok.example',   'hash_demo_07_non_real', TRUNC(SYSDATE) - 28);
INSERT INTO USERS (user_id, full_name, email, password_hash, created_at) VALUES (8, 'Hendra Wijaya', 'hendra.wijaya@kapok.example', 'hash_demo_08_non_real', TRUNC(SYSDATE) - 26);

PROMPT === 2. Seed WORKSPACES (3 baris) ===
INSERT INTO WORKSPACES (workspace_id, title, description, created_by, invite_code, created_at) VALUES (1, 'Proyek Riset Sistem Informasi',  'Koordinasi survei lapangan dan analisis hasil riset semester.', 1, 'KPK-RS01', TRUNC(SYSDATE) - 25);
INSERT INTO WORKSPACES (workspace_id, title, description, created_by, invite_code, created_at) VALUES (2, 'Panitia Seminar Nasional Kampus', 'Pengelolaan publikasi, sponsorship, dan teknis acara seminar.', 2, 'KPK-SM02', TRUNC(SYSDATE) - 20);
INSERT INTO WORKSPACES (workspace_id, title, description, created_by, invite_code, created_at) VALUES (3, 'Penyusunan Modul Praktikum',      'Penyusunan panduan praktikum dan uji coba perangkat lab.',      3, 'KPK-MP03', TRUNC(SYSDATE) - 26);

PROMPT === 3. Seed WORKSPACE_MEMBERS (12 baris) ===
INSERT INTO WORKSPACE_MEMBERS (member_id, workspace_id, user_id, role, joined_at) VALUES (1,  1, 1, 'LEADER', TRUNC(SYSDATE) - 25);
INSERT INTO WORKSPACE_MEMBERS (member_id, workspace_id, user_id, role, joined_at) VALUES (2,  1, 2, 'MEMBER', TRUNC(SYSDATE) - 24);
INSERT INTO WORKSPACE_MEMBERS (member_id, workspace_id, user_id, role, joined_at) VALUES (3,  1, 3, 'MEMBER', TRUNC(SYSDATE) - 24);
INSERT INTO WORKSPACE_MEMBERS (member_id, workspace_id, user_id, role, joined_at) VALUES (4,  1, 4, 'MEMBER', TRUNC(SYSDATE) - 23);
INSERT INTO WORKSPACE_MEMBERS (member_id, workspace_id, user_id, role, joined_at) VALUES (5,  1, 5, 'MEMBER', TRUNC(SYSDATE) - 22);
INSERT INTO WORKSPACE_MEMBERS (member_id, workspace_id, user_id, role, joined_at) VALUES (6,  2, 2, 'LEADER', TRUNC(SYSDATE) - 20);
INSERT INTO WORKSPACE_MEMBERS (member_id, workspace_id, user_id, role, joined_at) VALUES (7,  2, 4, 'MEMBER', TRUNC(SYSDATE) - 19);
INSERT INTO WORKSPACE_MEMBERS (member_id, workspace_id, user_id, role, joined_at) VALUES (8,  2, 6, 'MEMBER', TRUNC(SYSDATE) - 18);
INSERT INTO WORKSPACE_MEMBERS (member_id, workspace_id, user_id, role, joined_at) VALUES (9,  2, 7, 'MEMBER', TRUNC(SYSDATE) - 18);
INSERT INTO WORKSPACE_MEMBERS (member_id, workspace_id, user_id, role, joined_at) VALUES (10, 3, 3, 'LEADER', TRUNC(SYSDATE) - 26);
INSERT INTO WORKSPACE_MEMBERS (member_id, workspace_id, user_id, role, joined_at) VALUES (11, 3, 1, 'MEMBER', TRUNC(SYSDATE) - 25);
INSERT INTO WORKSPACE_MEMBERS (member_id, workspace_id, user_id, role, joined_at) VALUES (12, 3, 8, 'MEMBER', TRUNC(SYSDATE) - 24);

PROMPT === 4. Seed MILESTONES (6 baris) ===
INSERT INTO MILESTONES (milestone_id, workspace_id, title, target_date, status) VALUES (1, 1, 'Pengumpulan Data',     TRUNC(SYSDATE) - 5,  'Achieved');
INSERT INTO MILESTONES (milestone_id, workspace_id, title, target_date, status) VALUES (2, 1, 'Analisis dan Laporan', TRUNC(SYSDATE) + 14, 'Planned');
INSERT INTO MILESTONES (milestone_id, workspace_id, title, target_date, status) VALUES (3, 2, 'Proposal Sponsorship', TRUNC(SYSDATE) + 3,  'Planned');
INSERT INTO MILESTONES (milestone_id, workspace_id, title, target_date, status) VALUES (4, 2, 'Hari Pelaksanaan',     TRUNC(SYSDATE) + 25, 'Planned');
INSERT INTO MILESTONES (milestone_id, workspace_id, title, target_date, status) VALUES (5, 3, 'Draf Modul',           TRUNC(SYSDATE) - 8,  'Achieved');
INSERT INTO MILESTONES (milestone_id, workspace_id, title, target_date, status) VALUES (6, 3, 'Uji Coba Lab',         TRUNC(SYSDATE) + 10, 'Planned');

PROMPT === 5. Seed TASKS (15 baris) ===
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (1,  1, 1, 'Susun kuesioner responden',      'Rancang 20 pertanyaan skala Likert.',       'Done',        'High',   1,    TRUNC(SYSDATE) - 10, TRUNC(SYSDATE) - 20);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (2,  1, 1, 'Validasi daftar sampel',         'Cek kriteria minimal 50 responden.',        'Done',        'Medium', 2,    TRUNC(SYSDATE) - 8,  TRUNC(SYSDATE) - 20);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (3,  1, 1, 'Rekap hasil wawancara awal',     'Gabungkan catatan 5 narasumber inti.',      'Done',        'Medium', 1,    TRUNC(SYSDATE) - 5,  TRUNC(SYSDATE) - 18);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (4,  1, 2, 'Olah data statistik deskriptif', 'Hitung rata-rata dan distribusi jawaban.',  'In Progress', 'High',   3,    TRUNC(SYSDATE) + 2,  TRUNC(SYSDATE) - 10);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (5,  1, 2, 'Susun bab pembahasan hasil',     'Bandingkan temuan dengan target riset.',    'To Do',       'Medium', 4,    TRUNC(SYSDATE) + 5,  TRUNC(SYSDATE) - 5);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (6,  1, 2, 'Rapikan daftar lampiran',        'Tugas belum memiliki penanggung jawab.',    'To Do',       'Low',    NULL, TRUNC(SYSDATE) + 14, TRUNC(SYSDATE) - 3);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (7,  2, 3, 'Finalisasi tema seminar',        'Setujui judul dan narasumber utama.',       'Done',        'High',   2,    TRUNC(SYSDATE) - 5,  TRUNC(SYSDATE) - 15);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (8,  2, 3, 'Kirim proposal ke mitra',        'Follow-up daftar 10 calon sponsor.',        'In Progress', 'High',   4,    TRUNC(SYSDATE) + 1,  TRUNC(SYSDATE) - 12);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (9,  2, 3, 'Buat desain poster utama',       'Poster publikasi rasio 4:5 dan story.',     'To Do',       'High',   6,    TRUNC(SYSDATE) - 1,  TRUNC(SYSDATE) - 10);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (10, 2, 4, 'Konfirmasi ruang auditorium',    'Pastikan jadwal peminjaman dan proyektor.', 'To Do',       'Medium', 7,    TRUNC(SYSDATE) + 10, TRUNC(SYSDATE) - 7);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (11, 2, 4, 'Susun rundown acara',            'Atur durasi sesi materi dan tanya jawab.',  'To Do',       'Low',    6,    TRUNC(SYSDATE) + 20, TRUNC(SYSDATE) - 4);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (12, 3, 5, 'Tulis modul instalasi awal',     'Panduan konfigurasi perangkat praktikum.',  'Done',        'High',   3,    TRUNC(SYSDATE) - 12, TRUNC(SYSDATE) - 25);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (13, 3, 5, 'Susun soal latihan modul 1',     'Siapkan 5 soal dasar dan kunci jawaban.',   'Done',        'Medium', 1,    TRUNC(SYSDATE) - 10, TRUNC(SYSDATE) - 22);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (14, 3, 6, 'Review kelayakan lab',           'Cek ketersediaan jaringan dan proyektor.',  'Done',        'Medium', 3,    TRUNC(SYSDATE) + 3,  TRUNC(SYSDATE) - 10);
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (15, 3, 6, 'Simulasi pengerjaan modul',      'Uji waktu pengerjaan bersama asisten lab.', 'In Progress', 'High',   1,    TRUNC(SYSDATE) + 4,  TRUNC(SYSDATE) - 5);

PROMPT === 6. Seed TASK_STATUS_LOG (2 baris) ===
INSERT INTO TASK_STATUS_LOG (log_id, task_id, old_status, new_status, old_assigned_to, new_assigned_to, action_type, changed_by, changed_at) VALUES (1, 1, 'In Progress', 'Done',        1, 1, 'UPDATE', 'SEED_INIT', SYSTIMESTAMP - INTERVAL '10' DAY);
INSERT INTO TASK_STATUS_LOG (log_id, task_id, old_status, new_status, old_assigned_to, new_assigned_to, action_type, changed_by, changed_at) VALUES (2, 4, 'To Do',       'In Progress', 3, 3, 'UPDATE', 'SEED_INIT', SYSTIMESTAMP - INTERVAL '2' DAY);

PROMPT === 7. Demo DML (INSERT, UPDATE, DELETE task_id = 16) ===
INSERT INTO TASKS (task_id, workspace_id, milestone_id, title, description, status, priority, assigned_to, due_date, created_at) VALUES (16, 2, 3, 'Tugas sementara DML', 'Baris uji siklus INSERT-UPDATE-DELETE.', 'To Do', 'Low', 7, TRUNC(SYSDATE) + 6, TRUNC(SYSDATE));
UPDATE TASKS SET status = 'In Progress', priority = 'Medium' WHERE task_id = 16;
DELETE FROM TASKS WHERE task_id = 16;

COMMIT;

PROMPT === 8. Sinkronisasi sequence IDENTITY ===
ALTER TABLE USERS             MODIFY (user_id      GENERATED BY DEFAULT ON NULL AS IDENTITY (START WITH LIMIT VALUE));
ALTER TABLE WORKSPACES        MODIFY (workspace_id GENERATED BY DEFAULT ON NULL AS IDENTITY (START WITH LIMIT VALUE));
ALTER TABLE WORKSPACE_MEMBERS MODIFY (member_id    GENERATED BY DEFAULT ON NULL AS IDENTITY (START WITH LIMIT VALUE));
ALTER TABLE MILESTONES        MODIFY (milestone_id GENERATED BY DEFAULT ON NULL AS IDENTITY (START WITH LIMIT VALUE));
ALTER TABLE TASKS             MODIFY (task_id      GENERATED BY DEFAULT ON NULL AS IDENTITY (START WITH LIMIT VALUE));
ALTER TABLE TASK_STATUS_LOG   MODIFY (log_id       GENERATED BY DEFAULT ON NULL AS IDENTITY (START WITH LIMIT VALUE));

PROMPT === 9. Verifikasi jumlah baris (Target: 8, 3, 12, 6, 15, 2) ===
SELECT 'USERS' AS nama_tabel, COUNT(*) AS jumlah_baris FROM USERS
UNION ALL SELECT 'WORKSPACES',        COUNT(*) FROM WORKSPACES
UNION ALL SELECT 'WORKSPACE_MEMBERS', COUNT(*) FROM WORKSPACE_MEMBERS
UNION ALL SELECT 'MILESTONES',        COUNT(*) FROM MILESTONES
UNION ALL SELECT 'TASKS',             COUNT(*) FROM TASKS
UNION ALL SELECT 'TASK_STATUS_LOG',   COUNT(*) FROM TASK_STATUS_LOG;
