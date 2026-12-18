-- ============================================================
-- PROJECT: INDIA GENERAL ELECTION RESULT ANALYSIS 2024
-- DATABASE: MICROSOFT SQL SERVER (MSSQL)
-- FILE: 05_Party_Performance_Analysis.sql
-- AUTHOR: Vishal Thakare
-- ============================================================

-- OBJECTIVE:
-- Analyze party-wise seat performance in Maharashtra
-- during the 2024 Indian General Election.

-- ============================================================
-- Q10. WHICH PARTIES WON THE MOST SEATS IN MAHARASHTRA?
-- ============================================================

-- Calculate the number of seats won by each party
-- and rank parties by their total seats won.

SELECT
    pr.Party AS Party_Name,
    COUNT(DISTINCT cr.Constituency_ID) AS Seats_Won
FROM constituencywise_results cr

INNER JOIN partywise_results pr
    ON cr.Party_ID = pr.Party_ID

INNER JOIN statewise_results sr
    ON cr.Parliament_Constituency = sr.Parliament_Constituency

INNER JOIN states s
    ON sr.State_ID = s.State_ID

WHERE s.State = 'Maharashtra'

GROUP BY pr.Party

ORDER BY Seats_Won DESC;


-- ============================================================
-- ADDITIONAL ANALYSIS:
-- PARTY-WISE SEATS AND ALLIANCE CLASSIFICATION
-- ============================================================

-- Display seats won by each party in Maharashtra,
-- along with its assigned political alliance.
--
-- Prerequisite:
-- Run 04_Alliance_Analysis.sql first to create and
-- populate the party_alliance column.

SELECT
    pr.Party AS Party_Name,
    pr.party_alliance AS Party_Alliance,
    COUNT(DISTINCT cr.Constituency_ID) AS Seats_Won
FROM constituencywise_results cr

INNER JOIN partywise_results pr
    ON cr.Party_ID = pr.Party_ID

INNER JOIN statewise_results sr
    ON cr.Parliament_Constituency = sr.Parliament_Constituency

INNER JOIN states s
    ON sr.State_ID = s.State_ID

WHERE s.State = 'Maharashtra'

GROUP BY
    pr.Party,
    pr.party_alliance

ORDER BY Seats_Won DESC;


-- ============================================================
-- END OF PARTY PERFORMANCE ANALYSIS
-- ============================================================