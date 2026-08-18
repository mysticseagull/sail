IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'testing')
BEGIN
    CREATE DATABASE testing;
END
