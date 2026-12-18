-- ============================================================
-- PROJECT: INDIA GENERAL ELECTION RESULT ANALYSIS 2024
-- DATABASE: MICROSOFT SQL SERVER (MSSQL)
-- FILE: 01_Database_Setup.sql
-- AUTHOR: Vishal Thakare
-- ============================================================

-- 1. CREATE DATABASE (OPTIONAL)

USE master;
GO

IF DB_ID('India_General_Election_2024') IS NULL
BEGIN
    CREATE DATABASE India_General_Election_2024;
END;
GO

-- 2. SELECT DATABASE

USE India_General_Election_2024;
GO

-- ============================================================
-- 3. DATA IMPORT
-- ============================================================

-- Dataset Source: Kaggle
-- Import Method: SQL Server Management Studio (SSMS)
-- Import Tool: Import Flat File Wizard

-- Tables Imported:
-- 1. constituencywise_details
-- 2. constituencywise_results
-- 3. statewise_results
-- 4. states
-- 5. partywise_results

-- ============================================================
-- 4. VERIFY IMPORTED TABLES
-- ============================================================

SELECT
    TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_TYPE = 'BASE TABLE'
ORDER BY TABLE_NAME;

-- ============================================================
-- 5. VERIFY TABLE ROW COUNTS
-- ============================================================

SELECT 'constituencywise_details' AS Table_Name,
       COUNT(*) AS Total_Rows
FROM constituencywise_details

UNION ALL

SELECT 'constituencywise_results',
       COUNT(*)
FROM constituencywise_results

UNION ALL

SELECT 'statewise_results',
       COUNT(*)
FROM statewise_results

UNION ALL

SELECT 'states',
       COUNT(*)
FROM states

UNION ALL

SELECT 'partywise_results',
       COUNT(*)
FROM partywise_results;

-- ============================================================
-- EXPECTED ROW COUNTS
-- ============================================================

-- constituencywise_details : 8902
-- constituencywise_results : 543
-- statewise_results        : 543
-- states                   : 36
-- partywise_results        : 42

-- ============================================================
-- END OF DATABASE SETUP
-- ============================================================