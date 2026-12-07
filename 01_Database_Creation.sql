IF DB_ID('PharmacyDW') IS NULL
    CREATE DATABASE [PharmacyDW];
GO

USE [PharmacyDW]
go

-- create filegroups

ALTER DATABASE [PharmacyDW] ADD FILEGROUP FG_Dim;
ALTER DATABASE [PharmacyDW] ADD FILEGROUP FG_Idx;
ALTER DATABASE [PharmacyDW] ADD FILEGROUP FG_Fact_Part1;
ALTER DATABASE [PharmacyDW] ADD FILEGROUP FG_Fact_Part2;
GO

--create files for filegroups
-- File for dimensions
ALTER DATABASE [PharmacyDW] ADD FILE 
(NAME = 'DimFile', 
 FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL14.MSSQLSERVER\MSSQL\DATA\PharmacyDW_dim.ndf', 
 SIZE = 3MB, 
 FILEGROWTH = 1MB) 
TO FILEGROUP FG_Dim;
GO
-- File for indexes
ALTER DATABASE [PharmacyDW] ADD FILE 
(NAME = 'IdxFile', 
 FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL14.MSSQLSERVER\MSSQL\DATA\PharmacyDW_idx.ndf', 
 SIZE = 3MB,
 FILEGROWTH = 1MB) 
TO FILEGROUP FG_Idx;
GO
-- File for fact table partition 1 (Jan-Jun 2024)
ALTER DATABASE [PharmacyDW] ADD FILE 
(NAME = 'FactPart1', 
 FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL14.MSSQLSERVER\MSSQL\DATA\PharmacyDW_fact1.ndf', 
 SIZE = 5MB,
 FILEGROWTH = 2MB) 
TO FILEGROUP FG_Fact_Part1;
GO

-- File for fact table partition 2 (Jul-Dec 2024)
ALTER DATABASE [PharmacyDW] ADD FILE 
(NAME = 'FactPart2', 
 FILENAME = 'C:\Program Files\Microsoft SQL Server\MSSQL14.MSSQLSERVER\MSSQL\DATA\PharmacyDW_fact2.ndf', 
 SIZE = 5MB,
 FILEGROWTH = 2MB) 
TO FILEGROUP FG_Fact_Part2;
GO

-- create dimension tables
-- 1. date dimension 
CREATE TABLE Dim_Date (
	DateKey INT NOT NULL,         
    FullDate DATE NOT NULL,        
    WeekdayName VARCHAR(10) NOT NULL,  
    MonthName VARCHAR(10) NOT NULL,    
    Semester INT NOT NULL               -- 1 or 2 (for partitioning)
) ON FG_Dim;  
GO

-- 2. customer dimension
CREATE TABLE Dim_Customer (
    CustomerKey INT not null,
    CustomerName VARCHAR(50),
    Gender CHAR(1)            -- 'M' or 'F'
) ON FG_Dim;
GO


-- 3. medicine dimension
CREATE TABLE Dim_Medicine (
    MedicineKey INT not null,
    MedicineName VARCHAR(50),      
    ActiveIngredient VARCHAR(50),  
    Supplier VARCHAR(50)           
) ON FG_Dim;
GO

-- create primary keys
-- On the Index FileGroup (FG_Idx)


-- Add primary key to Dim_Date on Index FileGroup
ALTER TABLE Dim_Date
ADD CONSTRAINT PK_DimDate PRIMARY KEY (DateKey) ON FG_Idx;
GO

-- Add primary key to Dim_Customer on Index FileGroup
ALTER TABLE Dim_Customer
ADD CONSTRAINT PK_DimCustomer PRIMARY KEY (CustomerKey) ON FG_Idx;
GO

-- Add primary key to Dim_Medicine on Index FileGroup
ALTER TABLE Dim_Medicine
ADD CONSTRAINT PK_DimMedicine PRIMARY KEY (MedicineKey) ON FG_Idx;
GO

-- create prtitioning for fact table
-- partition by Semester (1=Jan-Jun, 2=Jul-Dec)


CREATE PARTITION FUNCTION PartBySemester (INT)
AS RANGE LEFT FOR VALUES (20240630);
GO


CREATE PARTITION SCHEME SchemeBySemester
AS PARTITION PartBySemester
TO (FG_Fact_Part1, FG_Fact_Part2);
GO


-- Create Fact_Sales with FOREIGN KEYS
CREATE TABLE Fact_Sales (
    SaleID INT IDENTITY(1,1),
    DateKey INT NOT NULL,
    CustomerKey INT NOT NULL,
    MedicineKey INT NOT NULL,
    Quantity INT NOT NULL,
    SaleDateKey INT NOT NULL,
    
   
    CONSTRAINT FK_Sales_Date FOREIGN KEY (DateKey) 
        REFERENCES Dim_Date(DateKey),
    CONSTRAINT FK_Sales_Customer FOREIGN KEY (CustomerKey) 
        REFERENCES Dim_Customer(CustomerKey),
    CONSTRAINT FK_Sales_Medicine FOREIGN KEY (MedicineKey) 
        REFERENCES Dim_Medicine(MedicineKey)
) ON SchemeBySemester(SaleDateKey);
GO


ALTER TABLE Fact_Sales
ADD CONSTRAINT PK_FactSales 
PRIMARY KEY (SaleID, SaleDateKey) ON FG_Idx;
GO
