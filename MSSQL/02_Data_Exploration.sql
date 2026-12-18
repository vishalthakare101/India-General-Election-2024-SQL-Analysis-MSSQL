-- ============================================================
-- PROJECT: INDIA GENERAL ELECTION RESULT ANALYSIS 2024
-- DATABASE: MICROSOFT SQL SERVER (MSSQL)
-- FILE: 02_Data_Exploration.sql
-- AUTHOR: Vishal Thakare
-- ============================================================

-- OBJECTIVE:
-- Explore the five election tables, inspect their structures,
-- identify columns, and verify record counts.

-- ============================================================
-- 1. CONSTITUENCYWISE DETAILS
-- ============================================================

-- Expected Rows: 8,902
-- Contains candidate-level voting information.
--
-- Columns:
-- S_N
-- Candidate
-- Party
-- EVM_Votes
-- Postal_Votes
-- Total_Votes
-- of_Votes
-- Constituency_ID

SELECT *
FROM constituencywise_details;

EXEC sp_help 'constituencywise_details';

SELECT COUNT(*) AS Total_Rows
FROM constituencywise_details;


-- ============================================================
-- 2. CONSTITUENCYWISE RESULTS
-- ============================================================

-- Expected Rows: 543
-- Contains constituency-level election results.
--
-- Columns:
-- S_No
-- Parliament_Constituency
-- Constituency_Name
-- Winning_Candidate
-- Total_Votes
-- Margin
-- Constituency_ID
-- Party_ID

SELECT *
FROM constituencywise_results;

EXEC sp_help 'constituencywise_results';

SELECT COUNT(*) AS Total_Rows
FROM constituencywise_results;


-- ============================================================
-- 3. STATEWISE RESULTS
-- ============================================================

-- Expected Rows: 543
-- Contains constituency results and state information.
--
-- Columns:
-- Constituency
-- Const_No
-- Parliament_Constituency
-- Leading_Candidate
-- Trailing_Candidate
-- Margin
-- Status
-- State_ID
-- State

SELECT *
FROM statewise_results;

EXEC sp_help 'statewise_results';

SELECT COUNT(*) AS Total_Rows
FROM statewise_results;


-- ============================================================
-- 4. STATES
-- ============================================================

-- Expected Rows: 36
-- Contains state identifiers and state names.
--
-- Columns:
-- State_ID
-- State

SELECT *
FROM states;

EXEC sp_help 'states';

SELECT COUNT(*) AS Total_Rows
FROM states;


-- ============================================================
-- 5. PARTYWISE RESULTS
-- ============================================================

-- Expected Rows: 42
-- Contains party information and seats won.
--
-- Columns:
-- Party
-- Won
-- Party_ID
-- party_alliance (added during alliance classification)

SELECT *
FROM partywise_results;

EXEC sp_help 'partywise_results';

SELECT COUNT(*) AS Total_Rows
FROM partywise_results;


-- ============================================================
-- END OF DATA EXPLORATION
-- ============================================================