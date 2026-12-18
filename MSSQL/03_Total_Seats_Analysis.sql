-- ============================================================
-- PROJECT: INDIA GENERAL ELECTION RESULT ANALYSIS 2024
-- DATABASE: MICROSOFT SQL SERVER (MSSQL)
-- FILE: 03_Total_Seats_Analysis.sql
-- AUTHOR: Vishal Thakare
-- ============================================================

-- OBJECTIVE:
-- Analyze the total number of parliamentary seats in India
-- and the distribution of seats across states.

-- ============================================================
-- Q1. TOTAL SEATS IN INDIA
-- ============================================================

-- Calculate the total number of parliamentary constituencies
-- available in the 2024 General Election.

SELECT
    COUNT(DISTINCT Parliament_Constituency) AS Total_Seats
FROM constituencywise_results;

-- Expected Result: 543 Seats


-- ============================================================
-- Q2. TOTAL SEATS AVAILABLE IN EACH STATE
-- ============================================================

-- Calculate the number of parliamentary seats available
-- in each state and sort them in descending order.

SELECT
    s.State AS State_Name,
    COUNT(DISTINCT cr.Parliament_Constituency) AS Total_Seats
FROM constituencywise_results cr

INNER JOIN statewise_results sr
    ON cr.Parliament_Constituency = sr.Parliament_Constituency

INNER JOIN states s
    ON sr.State_ID = s.State_ID

GROUP BY s.State

ORDER BY Total_Seats DESC;


-- ============================================================
-- END OF TOTAL SEATS ANALYSIS
-- =================================================