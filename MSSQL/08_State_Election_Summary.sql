-- ============================================================
-- PROJECT: INDIA GENERAL ELECTION RESULT ANALYSIS 2024
-- DATABASE: MICROSOFT SQL SERVER (MSSQL)
-- FILE: 08_State_Election_Summary.sql
-- AUTHOR: Vishal Thakare
-- ============================================================

-- OBJECTIVE:
-- Analyze Maharashtra's 2024 General Election results,
-- including seats, candidates, parties, total votes,
-- EVM votes, postal votes, and alliance performance.

-- ============================================================
-- Q13. MAHARASHTRA ELECTION SUMMARY
-- ============================================================

-- Calculate:
-- 1. Total parliamentary seats
-- 2. Total distinct candidate names
-- 3. Total distinct parties represented among winners
-- 4. Total votes (EVM + postal)
-- 5. Total EVM votes
-- 6. Total postal votes

SELECT
    COUNT(DISTINCT cr.Constituency_ID) AS Total_Seats,

    COUNT(DISTINCT cd.Candidate) AS Total_Candidates,

    COUNT(DISTINCT pr.Party) AS Total_Parties,

    SUM(cd.EVM_Votes + cd.Postal_Votes) AS Total_Votes,

    SUM(cd.EVM_Votes) AS Total_EVM_Votes,

    SUM(cd.Postal_Votes) AS Total_Postal_Votes

FROM constituencywise_details cd

INNER JOIN constituencywise_results cr
    ON cr.Constituency_ID = cd.Constituency_ID

INNER JOIN statewise_results sr
    ON cr.Parliament_Constituency = sr.Parliament_Constituency

INNER JOIN states s
    ON sr.State_ID = s.State_ID

INNER JOIN partywise_results pr
    ON cr.Party_ID = pr.Party_ID

WHERE s.State = 'Maharashtra';


-- ============================================================
-- EXPECTED RESULTS FROM PROJECT ANALYSIS
-- ============================================================

-- Total_Seats        : 48
-- Total_Candidates   : 1114
-- Total_Parties      : 7
-- Total_Votes        : 57179133
-- Total_EVM_Votes    : 56969710
-- Total_Postal_Votes : 209423


-- ============================================================
-- Q14. ALLIANCE-WISE SEATS WON IN MAHARASHTRA
-- ============================================================

-- Calculate seats won by NDA, I.N.D.I.A., and OTHER.
-- Requires party_alliance column from
-- 04_Alliance_Analysis.sql.

SELECT
    s.State AS State_Name,

    COUNT(DISTINCT CASE
        WHEN pr.party_alliance = 'NDA'
        THEN cr.Constituency_ID
    END) AS NDA_Seats_Won,

    COUNT(DISTINCT CASE
        WHEN pr.party_alliance = 'I.N.D.I.A'
        THEN cr.Constituency_ID
    END) AS INDIA_Seats_Won,

    COUNT(DISTINCT CASE
        WHEN pr.party_alliance = 'OTHER'
        THEN cr.Constituency_ID
    END) AS OTHER_Seats_Won

FROM constituencywise_results cr

INNER JOIN partywise_results pr
    ON cr.Party_ID = pr.Party_ID

INNER JOIN statewise_results sr
    ON cr.Parliament_Constituency = sr.Parliament_Constituency

INNER JOIN states s
    ON sr.State_ID = s.State_ID

WHERE s.State = 'Maharashtra'

GROUP BY s.State;


-- ============================================================
-- Q15. VERIFY TOTAL VOTES
-- ============================================================

-- Verify that EVM votes and postal votes reconcile
-- with the calculated total votes.

SELECT
    SUM(cd.EVM_Votes) AS Total_EVM_Votes,

    SUM(cd.Postal_Votes) AS Total_Postal_Votes,

    SUM(cd.EVM_Votes) + SUM(cd.Postal_Votes)
        AS Calculated_Total_Votes

FROM constituencywise_details cd

INNER JOIN constituencywise_results cr
    ON cd.Constituency_ID = cr.Constituency_ID

INNER JOIN statewise_results sr
    ON cr.Parliament_Constituency = sr.Parliament_Constituency

INNER JOIN states s
    ON sr.State_ID = s.State_ID

WHERE s.State = 'Maharashtra';


-- ============================================================
-- IMPORTANT NOTES
-- ============================================================

-- 1. COUNT(DISTINCT Constituency_ID) counts unique seats.

-- 2. COUNT(DISTINCT Candidate) counts distinct candidate
--    names, not necessarily distinct candidate records.

-- 3. COUNT(DISTINCT pr.Party) counts parties associated
--    with winning constituency results.

-- 4. SUM() calculates total EVM and postal votes.

-- 5. Verify join cardinality to avoid inflated totals.

-- 6. Results depend on the imported dataset and
--    the party alliance classifications used.

-- ============================================================
-- END OF STATE ELECTION SUMMARY
-- ============================================================