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

EXEC sp_check_missing_values 'ref_admin';