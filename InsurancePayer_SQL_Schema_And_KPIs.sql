-- Project: Healthcare Insurance Payer Analytics
-- Author: [Payel Das]
-- Environment: SQL Server 2022+
-- Created: 15-Aug-2025
-- Purpose: Data model for healthcare insurance KPIs and Power BI dashboard



USE HealthcarePayerDB;
GO

-- Drop view if exists
IF OBJECT_ID('vw_ClaimSummary', 'V') IS NOT NULL
    DROP VIEW vw_ClaimSummary;

-- Drop tables if exist (drop Claims first due to dependencies)
IF OBJECT_ID('Claims', 'U') IS NOT NULL
    DROP TABLE Claims;

IF OBJECT_ID('Members', 'U') IS NOT NULL
    DROP TABLE Members;

IF OBJECT_ID('Providers', 'U') IS NOT NULL
    DROP TABLE Providers;

IF OBJECT_ID('Diagnosis_Codes', 'U') IS NOT NULL
    DROP TABLE Diagnosis_Codes;

IF OBJECT_ID('Procedure_Codes', 'U') IS NOT NULL
    DROP TABLE Procedure_Codes;

IF OBJECT_ID('Claim_Status', 'U') IS NOT NULL
    DROP TABLE Claim_Status;


-- Members Table
CREATE TABLE Members (
    MemberID INT PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    DOB DATE,
    Gender CHAR(1),
    PlanType NVARCHAR(20),
    JoinDate DATE,
    State NVARCHAR(20)
);

-- Providers Table
CREATE TABLE Providers (
    ProviderID INT PRIMARY KEY,
    ProviderName NVARCHAR(100),
    Specialty NVARCHAR(50),
    State NVARCHAR(20)
);

-- Diagnosis Codes Table
CREATE TABLE Diagnosis_Codes (
    DiagnosisCode NVARCHAR(10) PRIMARY KEY,
    Description NVARCHAR(100)
);

-- Procedure Codes Table
CREATE TABLE Procedure_Codes (
    ProcedureCode NVARCHAR(10) PRIMARY KEY,
    Description NVARCHAR(100)
);

-- Claim Status Table
CREATE TABLE Claim_Status (
    StatusID INT PRIMARY KEY,
    Status NVARCHAR(20)
);

-- Claims Table
CREATE TABLE Claims (
    ClaimID INT PRIMARY KEY,
    MemberID INT FOREIGN KEY REFERENCES Members(MemberID),
    ProviderID INT FOREIGN KEY REFERENCES Providers(ProviderID),
    ClaimDate DATE,
    AmountBilled DECIMAL(10, 2),
    AmountPaid DECIMAL(10, 2),
    StatusID INT FOREIGN KEY REFERENCES Claim_Status(StatusID),
    DiagnosisCode NVARCHAR(10) FOREIGN KEY REFERENCES Diagnosis_Codes(DiagnosisCode),
    ProcedureCode NVARCHAR(10) FOREIGN KEY REFERENCES Procedure_Codes(ProcedureCode)
);



-- Make sure dependent data is cleared in the right order
DELETE FROM Claims;
DELETE FROM Members;
DELETE FROM Providers;
DELETE FROM Diagnosis_Codes;
DELETE FROM Procedure_Codes;
DELETE FROM Claim_Status;


-- Import Members.csv
BULK INSERT Members
FROM 'C:\Users\dpaye\OneDrive\Documents\SQL+POWER BI InsurancePayer\Members.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

-- Import Providers.csv
BULK INSERT Providers
FROM 'C:\Users\dpaye\OneDrive\Documents\SQL+POWER BI InsurancePayer\Providers.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

-- Import Diagnosis_Codes.csv
BULK INSERT Diagnosis_Codes
FROM 'C:\Users\dpaye\OneDrive\Documents\SQL+POWER BI InsurancePayer\Diagnosis_Codes.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

-- Import Procedure_Codes.csv
BULK INSERT Procedure_Codes
FROM 'C:\Users\dpaye\OneDrive\Documents\SQL+POWER BI InsurancePayer\Procedure_Codes.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

-- Import Claim_Status.csv
BULK INSERT Claim_Status
FROM 'C:\Users\dpaye\OneDrive\Documents\SQL+POWER BI InsurancePayer\Claim_Status.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);

-- Import Claims.csv
BULK INSERT Claims
FROM 'C:\Users\dpaye\OneDrive\Documents\SQL+POWER BI InsurancePayer\Claims.csv'
WITH (
    FIRSTROW = 2,
    FIELDTERMINATOR = ',',
    ROWTERMINATOR = '0x0a',
    TABLOCK
);


--Total Claims Submitted
SELECT COUNT(*) AS TotalClaims FROM Claims;


--Total Amount Billed
SELECT SUM(AmountBilled) AS TotalAmountBilled FROM Claims;


--Average Amount Billed
SELECT AVG(AmountBilled) AS AverageAmountBilled FROM Claims;

--Number of Unique Members
SELECT COUNT(DISTINCT MemberID) AS UniqueMembers FROM Claims;


SELECT COLUMN_NAME 
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Claim_Status';


--Claim Status Breakdown
SELECT cs.Status, COUNT(*) AS ClaimCount
FROM Claims c
JOIN Claim_Status cs ON c.StatusID = cs.StatusID
GROUP BY cs.Status;


SELECT COLUMN_NAME 
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Procedure_Codes';

--Top 5 Expensive Procedures
SELECT pc.Description, SUM(c.AmountBilled) AS TotalAmount
FROM Claims c
JOIN Procedure_Codes pc ON c.ProcedureCode = pc.ProcedureCode
GROUP BY pc.Description
ORDER BY TotalAmount DESC
OFFSET 0 ROWS FETCH NEXT 5 ROWS ONLY;

SELECT COLUMN_NAME 
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Providers';

--Top Providers by Amount Billed
SELECT p.ProviderName, SUM(c.AmountBilled) AS TotalBilled
FROM Claims c
JOIN Providers p ON c.ProviderID = p.ProviderID
GROUP BY p.ProviderName
ORDER BY TotalBilled DESC;

SELECT COLUMN_NAME 
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Claim_Status';

SELECT COLUMN_NAME 
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Procedure_Codes';

SELECT COLUMN_NAME 
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Providers';

SELECT COLUMN_NAME 
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Members';

SELECT COLUMN_NAME 
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Diagnosis_Codes';

SELECT COUNT(*) FROM Members;
SELECT COUNT(*) FROM Providers;
SELECT COUNT(*) FROM Claims;
SELECT COUNT(*) FROM Claim_Status;
SELECT COUNT(*) FROM Diagnosis_Codes;
SELECT COUNT(*) FROM Procedure_Codes;

