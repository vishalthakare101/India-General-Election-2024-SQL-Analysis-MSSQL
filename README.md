# India General Election 2024 | SQL Analysis (MSSQL)

An end-to-end SQL portfolio project exploring India's 2024 general election results using **Microsoft SQL Server (T-SQL)** and **SQL Server Management Studio (SSMS)**. The analysis covers parliamentary seats, political party and alliance performance, constituency winners, candidate-level votes, and Maharashtra election statistics.

## Project objectives

- Count parliamentary constituencies overall and by state.
- Summarize seats by party and by alliance (NDA, I.N.D.I.A., OTHER).
- Identify constituency winners and runners-up.
- Compare EVM and postal votes for candidates.
- Explore state-level and constituency-level election results, with a Maharashtra case study.

## Tools and techniques

- **Database:** Microsoft SQL Server
- **IDE:** SQL Server Management Studio (SSMS)
- **Language:** T-SQL
- **Techniques:** joins across multiple tables, `COUNT(DISTINCT)`, `SUM`, `CASE`, `GROUP BY`, subqueries, common table expressions (CTEs), `ROW_NUMBER()`, and `ALTER TABLE` / `UPDATE` for alliance classification.

## Database tables

| Table | Purpose |
| --- | --- |
| `constituencywise_details` | Candidate, party label, EVM votes, postal votes, total votes, and constituency ID. |
| `constituencywise_results` | Constituency-level winners, total votes, margins, constituency ID, and party ID. |
| `partywise_results` | Party names, party IDs, and aggregate seats won. |
| `statewise_results` | Constituency information, leading/trailing candidate, margin, and state ID. |
| `states` | State name and state ID lookup. |

### Logical join relationships

- `constituencywise_details.Constituency_ID` → `constituencywise_results.Constituency_ID`
- `constituencywise_results.Party_ID` → `partywise_results.Party_ID`
- `constituencywise_results.Parliament_Constituency` → `statewise_results.Parliament_Constituency`
- `statewise_results.State_ID` → `states.State_ID`

These are **logical join paths** used in the SQL analysis. Their uniqueness, null handling, and any enforced database constraints should be checked against the imported data. This is a relational ERD, not a pure star schema.

## Analysis topics

1. Total seats in India and seats by state.
2. Seats won by NDA and I.N.D.I.A. alliances and their constituent parties.
3. Additional `party_alliance` classification in `partywise_results`.
4. Party performance in Maharashtra.
5. Winning candidate name, party, votes, and margin for a selected constituency.
6. EVM versus postal votes by candidate.
7. Top EVM vote recipients by constituency.
8. Winner and runner-up identification with `ROW_NUMBER()` and CTEs.
9. Maharashtra election overview and vote totals.

## Selected results

The following are **outputs from the project's SQL queries** shared during development, not independently verified official election figures.

### Alliance seats (project classification)

| Alliance | Seats won |
| --- | ---: |
| NDA | 292 |
| I.N.D.I.A. | 234 |
| OTHER | 17 |
| **Total** | **543** |

These figures depend on the project's explicitly assigned party-to-alliance mapping; ensure mappings match the intended analysis period before interpreting the totals.

### Maharashtra summary (query output)

| Metric | Value |
| --- | ---: |
| Parliamentary seats | 48 |
| Distinct candidate names | 1,114 |
| Distinct parties associated with constituency winners | 7 |
| Total votes (EVM + postal) | 57,179,133 |
| EVM votes | 56,969,710 |
| Postal votes | 209,423 |

**Metric definitions matter:** The candidate query counts distinct *names*, not necessarily distinct candidate entries. The seven-party metric is obtained via `constituencywise_results.Party_ID` and therefore counts parties represented among constituency winners, not all parties that contested. Totals assume valid vote data and joins that do not unintentionally multiply candidate rows.

## Data source and attribution

- **Dataset platform:** Kaggle. The specific dataset page and creator should be added here once verified.
- **Learning inspiration:** Data Tutorials, India General Election Result Analysis 2024 SQL project.
- The CSV dataset is **not included** in this repository. Obtain it from the original Kaggle publisher and follow its usage terms.

## How to reproduce

1. Obtain the five original data tables from the Kaggle dataset publisher.
2. Import them into a SQL Server database, checking names, column types, and row counts.
3. Validate the integer/numeric vote fields, identifiers, missing values, and join cardinalities.
4. Open the project's `.sql` scripts in SSMS and run them in their numbered order (once uploaded).
5. Compare output row counts and totals before using findings in reports.

> **Note:** No raw dataset files are published here. SQL scripts, the ERD, and screenshots are intended to document the analytical workflow.

## Repository organization

- `README.md` — overview, methods, definitions, and findings.
- `MSSQL/` — T-SQL scripts organized by analysis topic.
- `ERD/` — database relationship diagram.
- `Screenshots/` — selected query outputs used to illustrate results.

## Skills demonstrated

Data exploration · Analytical SQL · Relational joins · Conditional aggregation · CTEs · Window functions · Data validation · Business metric interpretation · SQL project documentation

---

**Author:** Vishal Thakare  
**Project:** India General Election Result Analysis 2024 (MSSQL)
