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