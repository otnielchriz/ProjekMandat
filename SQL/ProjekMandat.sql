USE ProjekMandat

--==== buat login ====
-- Evan
CREATE LOGIN EvanSurfing
WITH PASSWORD = 'Gym123';

CREATE USER EvanSurfing FOR LOGIN EvanSurfing;
ALTER SERVER ROLE sysadmin ADD MEMBER EvanSurfing;

--Fallah
CREATE LOGIN GondronkSadat24
WITH PASSWORD = 'gondronk123';

CREATE USER GondronkSadat24 FOR LOGIN GondronkSadat24;
ALTER SERVER ROLE sysadmin ADD MEMBER GondronkSadat24;

--Otnil
CREATE LOGIN otnilgantenk
WITH PASSWORD = 'gantenk123';

CREATE USER otnilgantenk FOR LOGIN otnilgantenk;
ALTER SERVER ROLE sysadmin ADD MEMBER otnilgantenk;

--Afel
CREATE LOGIN afelbojonegoro
WITH PASSWORD = 'bojonergorojaya';

CREATE USER afelbojonegoro FOR LOGIN afelbojonegoro;
ALTER SERVER ROLE sysadmin ADD MEMBER afelbojonegoro;




--===== MASTER ========
--=====================


CREATE TABLE master_skill (
    skill_id INT PRIMARY KEY,
    nama_skill VARCHAR(100),
    kategori VARCHAR(50),
    deskripsi TEXT,
    is_active BIT,
    created_at DATETIME,
    updated_at DATETIME
);

BULK INSERT master_skill
FROM 'C:\master_skill.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);


--==============================
CREATE TABLE master_soft_skill (
    soft_skill_id INT PRIMARY KEY,
    nama_soft_skill VARCHAR(100),
    deskripsi TEXT,
    is_active BIT,
    created_at DATETIME
);

BULK INSERT master_soft_skill
FROM 'C:\master_soft_skill.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    CODEPAGE = '65001'
);

--=================================


CREATE TABLE master_tipe_pekerjaan (
    tipe_id INT PRIMARY KEY,
    kode VARCHAR(20),
    nama VARCHAR(100),
    deskripsi TEXT,
    is_active BIT
);

BULK INSERT master_tipe_pekerjaan
FROM 'C:\master_tipe_pekerjaan.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

--==================================

CREATE TABLE master_status_lamaran (
    status_id INT PRIMARY KEY,
    nama_status VARCHAR(100),
    deskripsi TEXT
);

BULK INSERT master_status_lamaran
FROM 'C:\master_status_lamaran.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

--===== REFERENSI ======
--======================

CREATE TABLE ref_admin (
    admin_id INT PRIMARY KEY,
    nama VARCHAR(100),
    email VARCHAR(100),
    password_hash TEXT,
    role VARCHAR(50),
    is_active BIT,
    created_at DATETIME
);

BULK INSERT ref_admin
FROM 'C:\ref_admin.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

--============================

CREATE TABLE ref_users (
    user_id INT PRIMARY KEY,
    nama_lengkap VARCHAR(150),
    email VARCHAR(100),
    password_hash TEXT,
    no_hp VARCHAR(20),
    kota VARCHAR(100),
    provinsi VARCHAR(100),
    pendidikan_terakhir VARCHAR(100),
    jurusan VARCHAR(100),
    is_verified BIT,
    is_active BIT,
    login_gagal INT,
    is_locked BIT,
    cv_path TEXT,
    created_at DATETIME,
    updated_at DATETIME
);

BULK INSERT ref_users
FROM 'C:\ref_users.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

--=======================================
CREATE TABLE ref_perusahaan (
    perusahaan_id INT PRIMARY KEY,
    nama_perusahaan VARCHAR(150),
    email VARCHAR(100),
    password_hash TEXT,
    industri VARCHAR(100),
    alamat TEXT,
    kota VARCHAR(100),
    provinsi VARCHAR(100),
    website TEXT,
    deskripsi TEXT,
    ukuran_perusahaan VARCHAR(50),
    status_validasi VARCHAR(50),
    admin_validator_id INT,
    tanggal_validasi DATETIME,
    login_gagal INT,
    is_locked BIT,
    is_active BIT,
    created_at DATETIME,
    updated_at DATETIME,

    FOREIGN KEY (admin_validator_id)
        REFERENCES ref_admin(admin_id)
);

BULK INSERT ref_perusahaan
FROM 'C:\ref_perusahaan.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

--===========================================

CREATE TABLE ref_lowongan_kerja (
    lowongan_id INT PRIMARY KEY,
    perusahaan_id INT,
    judul_pekerjaan VARCHAR(150),
    deskripsi TEXT,
    kualifikasi TEXT,
    lokasi VARCHAR(150),
    tipe_pekerjaan_id INT,
    gaji_min DECIMAL(15,2),
    gaji_max DECIMAL(15,2),
    status_validasi VARCHAR(50),
    admin_validator_id INT,
    tanggal_buka DATE,
    tanggal_tutup DATE,
    is_active BIT,
    created_at DATETIME,
    updated_at DATETIME,

    FOREIGN KEY (perusahaan_id)
        REFERENCES ref_perusahaan(perusahaan_id),

    FOREIGN KEY (tipe_pekerjaan_id)
        REFERENCES master_tipe_pekerjaan(tipe_id),

    FOREIGN KEY (admin_validator_id)
        REFERENCES ref_admin(admin_id)
);

BULK INSERT ref_lowongan_kerja
FROM 'C:\ref_lowongan_kerja.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    CODEPAGE = '65001'
);

--==================================

CREATE TABLE ref_skill_lowongan (
    skill_lowongan_id INT PRIMARY KEY,
    lowongan_id INT,
    skill_id INT,
    level_minimum VARCHAR(50),
    is_wajib BIT,

    FOREIGN KEY (lowongan_id)
        REFERENCES ref_lowongan_kerja(lowongan_id),

    FOREIGN KEY (skill_id)
        REFERENCES master_skill(skill_id)
);

BULK INSERT ref_skill_lowongan
FROM 'C:\ref_skill_lowongan.csv'
WITH (
    FORMAT = 'CSV',
    FIRSTROW = 2,
    FIELDQUOTE = '"',
    CODEPAGE = '65001'
);


--======= TRANSAKSI ===========
--=============================

CREATE TABLE trx_lamaran (
    lamaran_id INT PRIMARY KEY,
    user_id INT,
    lowongan_id INT,
    status_id INT,
    tanggal_lamar DATETIME,
    catatan_pelamar TEXT,
    admin_validator_id INT,
    tanggal_validasi DATETIME,
    created_at DATETIME,
    updated_at DATETIME,

    FOREIGN KEY (user_id)
        REFERENCES ref_users(user_id),

    FOREIGN KEY (lowongan_id)
        REFERENCES ref_lowongan_kerja(lowongan_id),

    FOREIGN KEY (status_id)
        REFERENCES master_status_lamaran(status_id),

    FOREIGN KEY (admin_validator_id)
        REFERENCES ref_admin(admin_id)
);

BULK INSERT trx_lamaran
FROM 'C:\trx_lamaran.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

--=====================================

CREATE TABLE trx_ranking_kandidat (
    ranking_id INT PRIMARY KEY,
    lamaran_id INT,
    lowongan_id INT,
    user_id INT,
    skor_skill DECIMAL(5,2),
    skor_project DECIMAL(5,2),
    skor_sertifikat DECIMAL(5,2),
    skor_total DECIMAL(5,2),
    ranking_posisi INT,
    created_at DATETIME,

    FOREIGN KEY (lamaran_id)
        REFERENCES trx_lamaran(lamaran_id),

    FOREIGN KEY (lowongan_id)
        REFERENCES ref_lowongan_kerja(lowongan_id),

    FOREIGN KEY (user_id)
        REFERENCES ref_users(user_id)
);


BULK INSERT trx_ranking_kandidat
FROM 'C:\trx_ranking_kandidat.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

--==============================
CREATE TABLE trx_project_user (
    project_id INT PRIMARY KEY,
    user_id INT,
    nama_project VARCHAR(150),
    deskripsi TEXT,
    url_project TEXT,
    tanggal_mulai DATE,
    tanggal_selesai DATE,
    created_at DATETIME,

    FOREIGN KEY (user_id)
        REFERENCES ref_users(user_id)
);

BULK INSERT trx_project_user
FROM 'C:\trx_project_user.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

--==================================
CREATE TABLE trx_project_skill (
    project_skill_id INT PRIMARY KEY,
    project_id INT,
    skill_id INT,

    FOREIGN KEY (project_id)
        REFERENCES trx_project_user(project_id),

    FOREIGN KEY (skill_id)
        REFERENCES master_skill(skill_id)
);

BULK INSERT trx_project_skill
FROM 'C:\trx_project_skill.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

--=====================================
CREATE TABLE trx_hard_skill_user (
    hard_skill_user_id INT PRIMARY KEY,
    user_id INT,
    skill_id INT,
    level VARCHAR(50),
    years_experience DECIMAL(3,1),
    created_at DATETIME,
    updated_at DATETIME,

    FOREIGN KEY (user_id)
        REFERENCES ref_users(user_id),

    FOREIGN KEY (skill_id)
        REFERENCES master_skill(skill_id)
);


BULK INSERT trx_hard_skill_user
FROM 'C:\trx_hard_skill_user.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

--====================================


CREATE TABLE trx_soft_skill_user (
    soft_skill_user_id INT PRIMARY KEY,
    user_id INT,
    soft_skill_id INT,
    rating DECIMAL(3,2),
    created_at DATETIME,

    FOREIGN KEY (user_id)
        REFERENCES ref_users(user_id),

    FOREIGN KEY (soft_skill_id)
        REFERENCES master_soft_skill(soft_skill_id)
);


BULK INSERT trx_soft_skill_user
FROM 'C:\trx_soft_skill_user.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

--================================================

CREATE TABLE trx_sertifikat_user (
    sertifikat_id INT PRIMARY KEY,
    user_id INT,
    nama_sertifikat VARCHAR(150),
    penerbit VARCHAR(150),
    nomor_sertifikat VARCHAR(100),
    tanggal_terbit DATE,
    tanggal_expired DATE,
    url_sertifikat TEXT,
    created_at DATETIME,

    FOREIGN KEY (user_id)
        REFERENCES ref_users(user_id)
);

BULK INSERT trx_sertifikat_user
FROM 'C:\trx_sertifikat_user.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);

--===================================

CREATE TABLE trx_sertifikat_skill (
    sertifikat_skill_id INT PRIMARY KEY,
    sertifikat_id INT,
    skill_id INT,

    FOREIGN KEY (sertifikat_id)
        REFERENCES trx_sertifikat_user(sertifikat_id),

    FOREIGN KEY (skill_id)
        REFERENCES master_skill(skill_id)
);

BULK INSERT trx_sertifikat_skill
FROM 'C:\trx_sertifikat_skill.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '\n',
    CODEPAGE = '65001',
    TABLOCK
);



-- Insert test data
INSERT INTO ref_users (
    user_id, nama_lengkap, email, password_hash, no_hp,
    kota, provinsi, pendidikan_terakhir, jurusan,
    is_verified, is_active, login_gagal, is_locked,
    cv_path, created_at, updated_at
)
VALUES
(1001,'Fajar Nugroho','user1001@email.com','a722c63db8ec8625af6cf71cb8c2d939','081234567001','Semarang','Jawa Tengah','S1','Teknik Informatika',1,1,0,0,'cv/user_1001.pdf','2025-06-01','2025-06-05'),

(1002,'Nadia Putri','user1002@email.com','c1572d05424d0ecb2a65ec6a82aeacbf','081234567002','Bandung','Jawa Barat','D3','Sistem Informasi',1,1,1,0,NULL,'2025-06-02','2025-06-06'),

(1003,'Rizal Maulana','user1003@email.com','3afc79b597f88a72528e864cf81856d2','081234567003','Surabaya','Jawa Timur','S1','Data Science',1,1,0,0,'cv/user_1003.pdf','2025-06-03','2025-06-07'),

(1004,'Putri Maharani','user1004@email.com','fc2921d9057ac44e549efaf0048b2512','081234567004','Yogyakarta','DI Yogyakarta','S2','Statistika',1,1,0,0,NULL,'2025-06-04','2025-06-08'),

(1005,'Arif Setiawan','user1005@email.com','d35f6fa9a79434bcd17f8049714ebfcb','081234567005','Malang','Jawa Timur','S1','Teknik Elektro',1,1,2,0,'cv/user_1005.pdf','2025-06-05','2025-06-09'),

(1006,'Dewi Lestari','user1006@email.com','e9568c9ea43ab05188410a7cf85f9f5e','081234567006','Bogor','Jawa Barat','D3','Manajemen Informatika',0,1,0,0,NULL,'2025-06-06','2025-06-10'),

(1007,'Bagus Pratama','user1007@email.com','8c96c3884a827355aed2c0f744594a52','081234567007','Medan','Sumatera Utara','SMA/SMK','Teknik Komputer',1,1,0,0,'cv/user_1007.pdf','2025-06-07','2025-06-11'),

(1008,'Salsa Nabila','user1008@email.com','ccd3cd18225730c5edfc69f964b9d7b3','081234567008','Palembang','Sumatera Selatan','S1','Sistem Informasi',1,1,0,0,NULL,'2025-06-08','2025-06-12'),

(1009,'Yoga Prakoso','user1009@email.com','c28cce9cbd2daf76f10eb54478bb0454','081234567009','Tangerang','Banten','S1','Informatika',1,1,1,0,'cv/user_1009.pdf','2025-06-09','2025-06-13'),

(1010,'Aulia Rahman','user1010@email.com','a3224611fd03510682690769d0195d66','081234567010','Bekasi','Jawa Barat','S2','Data Science',1,1,0,0,'cv/user_1010.pdf','2025-06-10','2025-06-14');



INSERT INTO trx_lamaran (
    lamaran_id,
    user_id,
    lowongan_id,
    status_id,
    tanggal_lamar,
    catatan_pelamar,
    admin_validator_id,
    tanggal_validasi,
    created_at,
    updated_at
)
VALUES
(2000001,1001,1,1,'2026-06-01','Melamar posisi Data Analyst',1,'2026-06-02','2026-06-01','2026-06-02'),
(2000002,1002,2,2,'2026-06-01','Memiliki pengalaman SQL dan Python',1,'2026-06-03','2026-06-01','2026-06-03'),
(2000003,1003,3,3,'2026-06-02','Tertarik pada bidang data science',2,'2026-06-04','2026-06-02','2026-06-04'),
(2000004,1004,4,1,'2026-06-02','Fresh graduate siap bekerja',2,'2026-06-03','2026-06-02','2026-06-03'),
(2000005,1005,5,4,'2026-06-03','Berpengalaman internship 1 tahun',1,'2026-06-05','2026-06-03','2026-06-05'),
(2000006,1006,1,2,'2026-06-03','Menguasai Power BI',3,'2026-06-04','2026-06-03','2026-06-04'),
(2000007,1007,2,1,'2026-06-04','Siap ditempatkan di seluruh Indonesia',1,'2026-06-05','2026-06-04','2026-06-05'),
(2000008,1008,3,3,'2026-06-04','Memiliki sertifikasi Data Analytics',2,'2026-06-06','2026-06-04','2026-06-06'),
(2000009,1009,4,2,'2026-06-05','Aktif mengikuti kompetisi data',3,'2026-06-07','2026-06-05','2026-06-07'),
(2000010,1010,5,1,'2026-06-05','Tertarik berkarir di bidang teknologi',1,'2026-06-06','2026-06-05','2026-06-06');


