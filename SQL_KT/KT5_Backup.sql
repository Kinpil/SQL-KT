-- 1. Восстанавливаю базу под новым именем, указывая новые файлы (WITH MOVE)
RESTORE DATABASE AutoSalon_Restored3
FROM DISK = 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\Backup\Backup_AutoSalon.bak'
WITH 
    MOVE 'AutoSalon' TO 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\AutoSalon_Restored3.mdf',
    MOVE 'AutoSalon_log' TO 'C:\Program Files\Microsoft SQL Server\MSSQL16.SQLEXPRESS\MSSQL\DATA\AutoSalon_Restored3_log.ldf',
    REPLACE;
GO