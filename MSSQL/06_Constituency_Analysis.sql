-- ============================================================
-- PROJECT: INDIA GENERAL ELECTION RESULT ANALYSIS 2024
-- DATABASE: MICROSOFT SQL SERVER (MSSQL)
-- FILE: 06_Constituency_Analysis.sql
-- AUTHOR: Vishal Thakare
-- ============================================================

-- OBJECTIVE:
-- Analyze constituency-level election results, including
-- winning candidates, political parties, total votes,
-- victory margins, and runner-up candidates.

-- ============================================================
-- Q9. WINNING CANDIDATE DETAILS FOR A SPECIFIC CONSTITUENCY
-- ============================================================

-- Identify the winning candidate, political party,
-- total votes, and margin of victory.
-- State: Maharashtra
-- Constituency: Akola

SELECT
    cr.Winning_Candidate,
    pr.Party AS Party_Name,
    cr.Total_Votes,
    cr.Margin,
    s.State AS State_Name,
    cr.Constituency_Name
FROM constituencywise_results cr

INNER JOIN partywise_results pr
    ON cr.Party_ID = pr.Party_ID

INNER JOIN statewise_results sr
    ON cr.Parliament_Constituency = sr.Parliament_Constituency

INNER JOIN states s
    ON sr.State_ID = s.State_ID

WHERE s.State = 'Maharashtra'
    AND cr.Constituency_Name = 'AKOLA';


-- ============================================================
-- Q12. WINNING CANDIDATE AND RUNNER-UP IN EACH CONSTITUENCY
-- ============================================================

-- Identify the winner and runner-up in every parliamentary
-- constituency of Maharashtra using a CTE and ROW_NUMBER().

WITH Ranked_Candidates AS
(
    SELECT
        cd.Constituency_ID,
        cd.Candidate,
        cd.Party,
        cd.EVM_Votes,
        cd.Postal_Votes,

        cd.EVM_Votes + cd.Postal_Votes AS Total_Votes,

        ROW_NUMBER() OVER (
            PARTITION BY cd.Constituency_ID
            ORDER BY cd.EVM_Votes + cd.Postal_Votes DESC
        ) AS VoteRank

    FROM constituencywise_details cd

    INNER JOIN constituencywise_results cr
        ON cr.Constituency_ID = cd.Constituency_ID

    INNER JOIN statewise_results sr
        ON cr.Parliament_Constituency = sr.Parliament_Constituency

    INNER JOIN states s
        ON sr.State_ID = s.State_ID

    WHERE s.State = 'Maharashtra'
)

SELECT
    cr.Constituency_Name,

    MAX(
        CASE
            WHEN rc.VoteRank = 1
            THEN rc.Candidate
        END
    ) AS Winning_Candidate,

    MAX(
        CASE
            WHEN rc.VoteRank = 2
            THEN rc.Candidate
        END
    ) AS Runnerup_Candidate

FROM Ranked_Candidates rc

INNER JOIN constituencywise_results cr
    ON rc.Constituency_ID = cr.Constituency_ID

GROUP BY cr.Constituency_Name

ORDER BY cr.Constituency_Name;


-- ============================================================
-- IMPORTANT NOTES
-- ============================================================

-- 1. ROW_NUMBER() ranks candidates by total votes
--    within each constituency.

-- 2. VoteRank = 1 identifies the highest-vote candidate.

-- 3. VoteRank = 2 identifies the second-highest-vote candidate.

-- 4. MAX(CASE WHEN...) converts ranked candidate rows
--    into separate winner and runner-up columns.

-- 5. Validate that the joins do not duplicate candidate
--    records before applying ROW_NUMBER().

-- 6. If candidates have equal votes, add a secondary
--    ORDER BY expression for deterministic ranking.

-- ============================================================
-- END OF CONSTITUENCY ANALYSIS
-- ============================================================