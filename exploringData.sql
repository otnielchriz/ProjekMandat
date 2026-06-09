USE ProjekMandat

select TOP 10 * from master_skill
select TOP 10 * from master_soft_skill
select TOP 10 * from master_tipe_pekerjaan
select TOP 10 * from master_status_lamaran

select TOP 10 * from ref_admin
select TOP 10 * from ref_users
select TOP 10 * from ref_perusahaan
select TOP 10 * from ref_lowongan_kerja
select TOP 10 * from ref_skill_lowongan

select TOP 10* from trx_hard_skill_user
select TOP 10* from trx_soft_skill_user
select TOP 10* from trx_lamaran
select TOP 10* from trx_project_skill
select TOP 10* from trx_project_user
select TOP 10* from trx_ranking_kandidat
select TOP 10* from trx_sertifikat_skill
select TOP 10* from trx_sertifikat_user


SELECT COUNT(*)
FROM trx_lamaran;


--SP cek misising Value
CREATE PROCEDURE sp_check_missing_values
    @TableName NVARCHAR(128)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SQL NVARCHAR(MAX) = '';

    SELECT @SQL = @SQL + '
    SELECT 
        ''' + COLUMN_NAME + ''' AS column_name,
        COUNT(*) AS total_rows,
        SUM(
            CASE 
                WHEN [' + COLUMN_NAME + '] IS NULL 
                THEN 1 
                ELSE 0 
            END
        ) AS null_count,
        CAST(
            100.0 * SUM(
                CASE 
                    WHEN [' + COLUMN_NAME + '] IS NULL 
                    THEN 1 
                    ELSE 0 
                END
            ) / COUNT(*) 
        AS DECIMAL(5,2)) AS null_percentage
    FROM [' + @TableName + ']
    UNION ALL
    '
    FROM INFORMATION_SCHEMA.COLUMNS
    WHERE TABLE_NAME = @TableName;

    -- hapus UNION ALL terakhir
    SET @SQL = LEFT(@SQL, LEN(@SQL) - 11);

    EXEC(@SQL);
END;
GO

EXEC sp_check_missing_values 'trx_project_user';
EXEC sp_check_missing_values 'ref_users';
EXEC sp_check_missing_values 'trx_lamaran';



--========================================
--sp ceck duplikat
CREATE PROCEDURE sp_check_duplicates
    @TableName NVARCHAR(128),
    @ColumnName NVARCHAR(128)
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @SQL NVARCHAR(MAX);

    SET @SQL = '
    SELECT 
        [' + @ColumnName + '] AS duplicate_value,
        COUNT(*) AS total_duplicate
    FROM [' + @TableName + ']
    GROUP BY [' + @ColumnName + ']
    HAVING COUNT(*) > 1
    ORDER BY total_duplicate DESC;
    ';

    EXEC(@SQL);
END;
GO

EXEC sp_check_duplicates 'ref_perusahaan', 'nama_perusahaan';
EXEC sp_check_duplicates 'ref_users', 'email';



-- coba insert data baru
USE ProjekMandat;
GO

INSERT INTO trx_lamaran (lamaran_id,user_id,lowongan_id,status_id,tanggal_lamar,catatan_pelamar,admin_validator_id,tanggal_validasi,created_at,updated_at)
VALUES (3000001,655,58,1,GETDATE(),'Data testing incremental ETL',NULL,NULL,GETDATE(),GETDATE());

SELECT COUNT(*)
FROM ProjekMandat.dbo.trx_lamaran;