-- ============================================================
-- PROJECT: INDIA GENERAL ELECTION RESULT ANALYSIS 2024
-- DATABASE: MICROSOFT SQL SERVER (MSSQL)
-- FILE: 07_Candidate_Vote_Analysis.sql
-- AUTHOR: Vishal Thakare
-- ============================================================

-- OBJECTIVE:
-- Analyze candidate-level voting performance, including
-- EVM votes, postal votes, and top-performing candidates
-- across parliamentary constituencies.

-- ============================================================
-- Q9. EVM VOTES VS POSTAL VOTES IN A SPECIFIC CONSTITUENCY
-- ============================================================

-- Display the distribution of EVM and postal votes
-- received by candidates in the Akola constituency.

SELECT
    cd.Candidate,
    cd.EVM_Votes,
    cd.Postal_Votes,
    cr.Constituency_Name
FROM constituencywise_details cd

INNER JOIN constituencywise_results cr
    ON cd.Constituency_ID = cr.Constituency_ID

WHERE cr.Constituency_Name = 'AKOLA'

ORDER BY cd.EVM_Votes DESC;


-- ============================================================
-- Q11. TOP 10 CANDIDATES WITH HIGHEST EVM VOTES
-- ============================================================

-- Identify the candidate receiving the highest number
-- of EVM votes in each constituency.
-- Return the top 10 constituency leaders overall.

WITH EVM_Ranking AS
(
    SELECT
        cr.Constituency_Name,
        cd.Constituency_ID,
        cd.Candidate,
        cd.EVM_Votes,

        ROW_NUMBER() OVER (
            PARTITION BY cd.Constituency_ID
            ORDER BY
                cd.EVM_Votes DESC,
                cd.Candidate ASC
        ) AS VoteRank

    FROM constituencywise_details cd

    INNER JOIN constituencywise_results cr
        ON cd.Constituency_ID = cr.Constituency_ID
)

SELECT TOP 10
    Constituency_Name,
    Constituency_ID,
    Candidate,
    EVM_Votes
FROM EVM_Ranking

WHERE VoteRank = 1

ORDER BY EVM_Votes DESC, Constituency_ID ASC;


-- ============================================================
-- ALTERNATIVE APPROACH: CORRELATED SUBQUERY
-- ============================================================

-- Retrieve candidates who received the maximum EVM votes
-- within their respective constituencies.
-- Unlike ROW_NUMBER(), this approach includes tied leaders.

SELECT TOP 10
    cr.Constituency_Name,
    cd.Constituency_ID,
    cd.Candidate,
    cd.EVM_Votes
FROM constituencywise_details cd

INNER JOIN constituencywise_results cr
    ON cd.Constituency_ID = cr.Constituency_ID

WHERE cd.EVM_Votes = (
    SELECT MAX(cd1.EVM_Votes)
    FROM constituencywise_details cd1
    WHERE cd1.Constituency_ID = cd.Constituency_ID
)

ORDER BY
    cd.EVM_Votes DESC,
    cd.Constituency_ID ASC,
    cd.Candidate ASC;


-- ============================================================
-- IMPORTANT NOTES
-- ============================================================

-- 1. EVM_Votes represents votes recorded through
--    Electronic Voting Machines.

-- 2. Postal_Votes represents votes received through
--    postal ballots.

-- 3. ROW_NUMBER() assigns a unique ranking within
--    each constituency.

-- 4. PARTITION BY Constituency_ID ensures candidates
--    are ranked separately for each constituency.

-- 5. VoteRank = 1 identifies the candidate receiving
--    the highest EVM votes in that constituency.

-- 6. TOP 10 limits the final result to ten records.

-- 7. The correlated subquery retains tied leaders,
--    while ROW_NUMBER() selects one candidate per seat.

-- 8. Validate NULL values, tied votes, and duplicate
--    candidate records when interpreting rankings.

-- ============================================================
-- END OF CANDIDATE VOTE ANALYSIS
-- ============================================================