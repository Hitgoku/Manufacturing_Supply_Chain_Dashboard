SET NOCOUNT ON;
GO

create database PANASONY_NEW_DATABASE
USE PANASONY_NEW_DATABASE

CREATE TABLE dbo.DimChannel (
    ChannelKey     INT IDENTITY(1,1) PRIMARY KEY,
    ChannelName    VARCHAR(50) NOT NULL UNIQUE  -- Retail, B2B, Distributor, Online, OEM
);
-- DimChannel
IF OBJECT_ID('dbo.DimChannel','U') IS NOT NULL BEGIN DELETE FROM dbo.DimChannel; END

INSERT INTO dbo.DimChannel (ChannelName)
VALUES
(N'Retail'),
(N'B2B'),
(N'Distributor'),
(N'Online'),
(N'OEM');
GO

SELECT * FROM dbo.DimChannel