
USE ProjekMandat_DW



--=========== DIMANTIONAL TABLE ===============
CREATE TABLE dim_user (
    dim_user_key INT IDENTITY(1,1) PRIMARY KEY,
    user_id INT,
    nama_lengkap VARCHAR(150),
    kota VARCHAR(100),
    provinsi VARCHAR(100),
    pendidikan_terakhir VARCHAR(100),
    jurusan VARCHAR(100),
    created_at DATETIME
);

select * from dim_user

CREATE TABLE dim_perusahaan (
    dim_perusahaan_key INT IDENTITY(1,1) PRIMARY KEY,
    perusahaan_id INT,
    nama_perusahaan VARCHAR(150),
    industri VARCHAR(100),
    kota VARCHAR(100),
    provinsi VARCHAR(100),

    ukuran_perusahaan_raw VARCHAR(50),
    kategori_ukuran VARCHAR(50),

    created_at DATETIME
);

select * from dim_perusahaan



CREATE TABLE dim_lowongan (
    dim_lowongan_key INT IDENTITY(1,1) PRIMARY KEY,

    lowongan_id INT,
    judul_pekerjaan VARCHAR(150),
    lokasi VARCHAR(150),

    gaji_min DECIMAL(15,2),
    gaji_max DECIMAL(15,2),

    tipe_pekerjaan VARCHAR(50),

    status_validasi VARCHAR(50),

    tanggal_buka DATE,
    tanggal_tutup DATE,

    created_at DATETIME
);

select * from dim_lowongan


CREATE TABLE dim_status (
    dim_status_key INT IDENTITY(1,1) PRIMARY KEY,
    status_id INT,
    nama_status VARCHAR(100)
);

select * from dim_status

CREATE TABLE dim_waktu (
    dim_waktu_key INT IDENTITY(1,1) PRIMARY KEY,
    tanggal DATE,
    hari INT,
    bulan INT,
    nama_bulan VARCHAR(20),
    tahun INT,
    kuartal INT
);

select * from dim_waktu

--=========== FACT TABLE ===============
CREATE TABLE fact_lamaran (
    fact_lamaran_key BIGINT IDENTITY(1,1) PRIMARY KEY,

    lamaran_id INT NOT NULL,

    dim_user_key INT,
    dim_lowongan_key INT,
    dim_perusahaan_key INT,
    dim_status_key INT,
    dim_waktu_key INT,

    total_lamaran INT DEFAULT 1,
    created_at DATETIME,

    CONSTRAINT uq_fact_lamaran_lamaran_id UNIQUE (lamaran_id),

    FOREIGN KEY (dim_user_key) REFERENCES dim_user(dim_user_key),
    FOREIGN KEY (dim_lowongan_key) REFERENCES dim_lowongan(dim_lowongan_key),
    FOREIGN KEY (dim_perusahaan_key) REFERENCES dim_perusahaan(dim_perusahaan_key),
    FOREIGN KEY (dim_status_key) REFERENCES dim_status(dim_status_key),
    FOREIGN KEY (dim_waktu_key) REFERENCES dim_waktu(dim_waktu_key)
);

drop table fact_lamaran

select * from fact_lamaran

--============ INDEXING =============
CREATE INDEX idx_dim_user_user_id
ON dim_user(user_id);

CREATE INDEX idx_dim_lowongan_lowongan_id
ON dim_lowongan(lowongan_id);

CREATE INDEX idx_dim_perusahaan_perusahaan_id
ON dim_perusahaan(perusahaan_id);

CREATE INDEX idx_dim_status_status_id
ON dim_status(status_id);

CREATE INDEX idx_dim_waktu_tanggal
ON dim_waktu(tanggal);

-- Fact Lamaran
CREATE INDEX idx_fact_lamaran_lamaran_id
ON fact_lamaran(lamaran_id);


SELECT COUNT(*) AS total_fact
FROM fact_lamaran;





--======== EKSPLORASI DW ================

DELETE FROM fact_lamaran;

DELETE FROM dim_user;
DELETE FROM dim_status;
DELETE FROM dim_perusahaan;
DELETE FROM dim_lowongan;
DELETE FROM dim_waktu;

DBCC CHECKIDENT ('fact_lamaran', RESEED, 0);
DBCC CHECKIDENT ('dim_user', RESEED, 0);
DBCC CHECKIDENT ('dim_status', RESEED, 0);
DBCC CHECKIDENT ('dim_perusahaan', RESEED, 0);
DBCC CHECKIDENT ('dim_lowongan', RESEED, 0);
DBCC CHECKIDENT ('dim_waktu', RESEED, 0);


SELECT COUNT(*) AS dim_user FROM dim_user;
SELECT COUNT(*) AS dim_status FROM dim_status;
SELECT COUNT(*) AS dim_perusahaan FROM dim_perusahaan;
SELECT COUNT(*) AS dim_lowongan FROM dim_lowongan;
SELECT COUNT(*) AS dim_waktu FROM dim_waktu;
SELECT COUNT(*) AS fact_lamaran FROM fact_lamaran;


