/*
 * Multi Source Data Integration
 * Project #66 - Complete Database Implementation
 * SQL Server 2008/2012
 * Technology: SSIS
 * Created: 2012
 */

USE master;
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = 'IntegrationETL')
BEGIN
    ALTER DATABASE IntegrationETL SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE IntegrationETL;
END
GO

CREATE DATABASE IntegrationETL
ON PRIMARY
(
    NAME = 'IntegrationETL_Data',
    FILENAME = 'C:\SQLData\IntegrationETL_Data.mdf',
    SIZE = 100MB,
    MAXSIZE = 5GB,
    FILEGROWTH = 10MB
)
LOG ON
(
    NAME = 'IntegrationETL_Log',
    FILENAME = 'C:\SQLData\IntegrationETL_Log.ldf',
    SIZE = 50MB,
    MAXSIZE = 1GB,
    FILEGROWTH = 5MB
);
GO

ALTER DATABASE IntegrationETL SET RECOVERY SIMPLE;
ALTER DATABASE IntegrationETL SET AUTO_UPDATE_STATISTICS ON;
GO

USE IntegrationETL;
GO

PRINT 'Database IntegrationETL created successfully';
PRINT 'Project: Multi Source Data Integration';
PRINT 'Description: Multiple systems data combination';
GO
