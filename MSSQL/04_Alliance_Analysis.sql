-- ============================================================
-- PROJECT: INDIA GENERAL ELECTION RESULT ANALYSIS 2024
-- DATABASE: MICROSOFT SQL SERVER (MSSQL)
-- FILE: 04_Alliance_Analysis.sql
-- AUTHOR: Vishal Thakare
-- ============================================================

-- OBJECTIVE:
-- Analyze seats won by NDA, I.N.D.I.A., and OTHER alliances
-- in the 2024 Indian General Election.

-- ============================================================
-- Q3. TOTAL SEATS WON BY NDA ALLIANCE
-- ============================================================

SELECT
    SUM(
        CASE
            WHEN Party IN (
                'Bharatiya Janata Party - BJP',
                'Telugu Desam - TDP',
                'Janata Dal (United) - JD(U)',
                'Shiv Sena - SHS',
                'AJSU Party - AJSUP',
                'Apna Dal (Soneylal) - ADAL',
                'Asom Gana Parishad - AGP',
                'Hindustani Awam Morcha (Secular) - HAMS',
                'Janasena Party - JnP',
                'Janata Dal (Secular) - JD(S)',
                'Lok Janshakti Party(Ram Vilas) - LJPRV',
                'Nationalist Congress Party - NCP',
                'Rashtriya Lok Dal - RLD',
                'Sikkim Krantikari Morcha - SKM'
            )
            THEN Won
            ELSE 0
        END
    ) AS NDA_Total_Seats_Won
FROM partywise_results;


-- ============================================================
-- Q4. SEATS WON BY EACH NDA ALLIANCE PARTY
-- ============================================================

SELECT
    Party AS Party_Name,
    Won AS Seats_Won
FROM partywise_results
WHERE Party IN (
    'Bharatiya Janata Party - BJP',
    'Telugu Desam - TDP',
    'Janata Dal (United) - JD(U)',
    'Shiv Sena - SHS',
    'AJSU Party - AJSUP',
    'Apna Dal (Soneylal) - ADAL',
    'Asom Gana Parishad - AGP',
    'Hindustani Awam Morcha (Secular) - HAMS',
    'Janasena Party - JnP',
    'Janata Dal (Secular) - JD(S)',
    'Lok Janshakti Party(Ram Vilas) - LJPRV',
    'Nationalist Congress Party - NCP',
    'Rashtriya Lok Dal - RLD',
    'Sikkim Krantikari Morcha - SKM'
)
ORDER BY Seats_Won DESC;


-- ============================================================
-- Q5. TOTAL SEATS WON BY I.N.D.I.A. ALLIANCE
-- ============================================================

SELECT
    SUM(
        CASE
            WHEN Party IN (
                'Indian National Congress - INC',
                'Aam Aadmi Party - AAAP',
                'All India Trinamool Congress - AITC',
                'Bharat Adivasi Party - BHRTADVSIP',
                'Communist Party of India (Marxist) - CPI(M)',
                'Communist Party of India (Marxist-Leninist) (Liberation) - CPI(ML)(L)',
                'Communist Party of India - CPI',
                'Dravida Munnetra Kazhagam - DMK',
                'Indian Union Muslim League - IUML',
                'Jammu & Kashmir National Conference - JKN',
                'Jharkhand Mukti Morcha - JMM',
                'Kerala Congress - KEC',
                'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
                'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
                'Rashtriya Janata Dal - RJD',
                'Rashtriya Loktantrik Party - RLTP',
                'Revolutionary Socialist Party - RSP',
                'Samajwadi Party - SP',
                'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
                'Viduthalai Chiruthaigal Katchi - VCK'
            )
            THEN Won
            ELSE 0
        END
    ) AS INDIA_Total_Seats_Won
FROM partywise_results;


-- ============================================================
-- Q6. SEATS WON BY EACH I.N.D.I.A. ALLIANCE PARTY
-- ============================================================

SELECT
    Party AS Party_Name,
    Won AS Seats_Won
FROM partywise_results
WHERE Party IN (
    'Indian National Congress - INC',
    'Aam Aadmi Party - AAAP',
    'All India Trinamool Congress - AITC',
    'Bharat Adivasi Party - BHRTADVSIP',
    'Communist Party of India (Marxist) - CPI(M)',
    'Communist Party of India (Marxist-Leninist) (Liberation) - CPI(ML)(L)',
    'Communist Party of India - CPI',
    'Dravida Munnetra Kazhagam - DMK',
    'Indian Union Muslim League - IUML',
    'Jammu & Kashmir National Conference - JKN',
    'Jharkhand Mukti Morcha - JMM',
    'Kerala Congress - KEC',
    'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
    'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
    'Rashtriya Janata Dal - RJD',
    'Rashtriya Loktantrik Party - RLTP',
    'Revolutionary Socialist Party - RSP',
    'Samajwadi Party - SP',
    'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
    'Viduthalai Chiruthaigal Katchi - VCK'
)
ORDER BY Seats_Won DESC;


-- ============================================================
-- Q7. ADD PARTY ALLIANCE CLASSIFICATION COLUMN
-- ============================================================

-- Create the column only if it does not already exist.

IF COL_LENGTH('dbo.partywise_results', 'party_alliance') IS NULL
BEGIN
    ALTER TABLE dbo.partywise_results
    ADD party_alliance VARCHAR(50);
END;
GO

-- ============================================================
-- CLASSIFY I.N.D.I.A. ALLIANCE PARTIES
-- ============================================================

UPDATE partywise_results
SET party_alliance = 'I.N.D.I.A'
WHERE Party IN (
    'Indian National Congress - INC',
    'Aam Aadmi Party - AAAP',
    'All India Trinamool Congress - AITC',
    'Bharat Adivasi Party - BHRTADVSIP',
    'Communist Party of India (Marxist) - CPI(M)',
    'Communist Party of India (Marxist-Leninist) (Liberation) - CPI(ML)(L)',
    'Communist Party of India - CPI',
    'Dravida Munnetra Kazhagam - DMK',
    'Indian Union Muslim League - IUML',
    'Jammu & Kashmir National Conference - JKN',
    'Jharkhand Mukti Morcha - JMM',
    'Kerala Congress - KEC',
    'Marumalarchi Dravida Munnetra Kazhagam - MDMK',
    'Nationalist Congress Party Sharadchandra Pawar - NCPSP',
    'Rashtriya Janata Dal - RJD',
    'Rashtriya Loktantrik Party - RLTP',
    'Revolutionary Socialist Party - RSP',
    'Samajwadi Party - SP',
    'Shiv Sena (Uddhav Balasaheb Thackrey) - SHSUBT',
    'Viduthalai Chiruthaigal Katchi - VCK'
);


-- ============================================================
-- CLASSIFY NDA ALLIANCE PARTIES
-- ============================================================

UPDATE partywise_results
SET party_alliance = 'NDA'
WHERE Party IN (
    'Bharatiya Janata Party - BJP',
    'Telugu Desam - TDP',
    'Janata Dal (United) - JD(U)',
    'Shiv Sena - SHS',
    'AJSU Party - AJSUP',
    'Apna Dal (Soneylal) - ADAL',
    'Asom Gana Parishad - AGP',
    'Hindustani Awam Morcha (Secular) - HAMS',
    'Janasena Party - JnP',
    'Janata Dal (Secular) - JD(S)',
    'Lok Janshakti Party(Ram Vilas) - LJPRV',
    'Nationalist Congress Party - NCP',
    'Rashtriya Lok Dal - RLD',
    'Sikkim Krantikari Morcha - SKM'
);


-- ============================================================
-- CLASSIFY ALL REMAINING PARTIES AS OTHER
-- ============================================================

UPDATE partywise_results
SET party_alliance = 'OTHER'
WHERE party_alliance IS NULL;


-- ============================================================
-- VERIFY PARTY ALLIANCE CLASSIFICATION
-- ============================================================

SELECT
    Party,
    Won,
    party_alliance
FROM partywise_results
ORDER BY party_alliance, Won DESC;


-- ============================================================
-- Q8. WHICH ALLIANCE WON THE MOST SEATS?
-- ============================================================

SELECT
    party_alliance,
    SUM(Won) AS Total_Seats_Won
FROM partywise_results
GROUP BY party_alliance
ORDER BY Total_Seats_Won DESC;


-- ============================================================
-- EXPECTED RESULTS FROM PROJECT ANALYSIS
-- ============================================================

-- NDA       : 292
-- I.N.D.I.A : 234
-- OTHER     : 17
-- TOTAL     : 543

-- NOTE:
-- Alliance results depend on the party classification
-- used in this project. Validate party names and
-- alliance membership against the intended dataset.

-- ============================================================
-- END OF ALLIANCE ANALYSIS
-- ============================================================