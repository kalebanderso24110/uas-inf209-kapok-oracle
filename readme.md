# KAPOK — Basis Data Relasional & PL/SQL (INF209)

Repositori tugas akhir mata kuliah **INF209 – Basis Data** di **Universitas Pembangunan Jaya** dengan dosen pengampu **Riny Nurhajati, S.T., M.T.I.**, menggunakan studi kasus **KAPOK** pada **Oracle Database 26ai** (`FREEPDB1`, skema `UAS_KAPOK`).

## Anggota Tim
- **Kaleb Anderson Suwages** — `2025071022`
- **Zona Rizki Fadillah** — `2025077003`

## Lingkungan Basis Data
- **DBMS**: Oracle Database 26ai
- **PDB**: `FREEPDB1`
- **Skema Kerja**: `UAS_KAPOK`
- **Baseline Data Utama (`8, 3, 12, 6, 15, 2`)**:
  - `USERS`: `8` baris
  - `WORKSPACES`: `3` baris
  - `WORKSPACE_MEMBERS`: `12` baris
  - `MILESTONES`: `6` baris
  - `TASKS`: `15` baris
  - `TASK_STATUS_LOG`: `2` baris

## Struktur Folder
- `soal 1 D01-D02/` — Desain awal, normalisasi (3NF), dan pemodelan ER
- `SOAL 2 D03-d07/` — DDL, DML, seeding data, dan skrip eksekusi inti
- `Soal 3 D09-D10/` — *Query* analitis, *view*, kontrol transaksi, *index*, dan PL/SQL
- `SOAL 4 D10/` — Keamanan akses (`GRANT`/`REVOKE`), pengujian, dan validasi objek
- `Soal 5 D11-D12/` — Publikasi, presentasi, demo, dan paket akhir pengumpulan

## Urutan Eksekusi Skrip (Ringkas)
1. Hubungkan ke `FREEPDB1` dan gunakan skema `UAS_KAPOK` (pastikan *privilege* serta kuota *tablespace* sudah aktif).
2. Jalankan skrip DDL tabel (`USERS`, `WORKSPACES`, `WORKSPACE_MEMBERS`, `MILESTONES`, `TASKS`, `TASK_STATUS_LOG`) beserta *constraint* dan *index*.
3. Jalankan skrip *seeding* data awal hingga *baseline* `8, 3, 12, 6, 15, 2` terpenuhi.
4. Jalankan skrip *query* analitis, *view*, kontrol transaksi (`SAVEPOINT`, `ROLLBACK TO`, `COMMIT`, `ROLLBACK`), serta objek PL/SQL (*trigger* & *procedure*).
5. Jalankan skrip pengujian keamanan akses dan `06_demo_1_2_menit.sql` untuk verifikasi akhir.
