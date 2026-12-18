# India General Election Result Analysis 2024 | MSSQL

**An end-to-end SQL portfolio project by Vishal Thakare**

Analyzing the 2024 Indian General Election with **Microsoft SQL Server (T-SQL)** and **SQL Server Management Studio (SSMS)**. The project examines seat distribution, party and alliance performance, candidate voting patterns, constituency winners and runners-up, and a detailed Maharashtra election summary.

> **Scope:** SQL-only project using MSSQL. Raw CSV files are not included in this repository.

## Project Objectives

- Calculate total parliamentary seats and state-wise seat distribution.
- Analyze party-wise and NDA / I.N.D.I.A. / OTHER alliance seat totals.
- Explore constituency winners, runners-up, and victory margins.
- Compare EVM and postal votes at candidate level.
- Use analytical SQL techniques, including multi-table joins, CTEs, window functions, and conditional aggregation.
- Produce a Maharashtra-level election summary.

## Tools and SQL Skills

| Category | Details |
| --- | --- |
| Database | Microsoft SQL Server (MSSQL) |
| IDE | SQL Server Management Studio (SSMS) |
| Language | T-SQL |
| SQL techniques | `JOIN`, `COUNT(DISTINCT)`, `SUM`, `CASE`, `GROUP BY`, `ORDER BY`, correlated subqueries, CTEs, `ROW_NUMBER()`, `PARTITION BY`, `ALTER TABLE`, `UPDATE` |

## Database Overview

Five relational tables were used:

| Table | Records observed | Purpose |
| --- | ---: | --- |
| `constituencywise_details` | 8,902 | Candidate-level party labels, EVM votes, postal votes, and total votes |
| `constituencywise_results` | 543 | Constituency winners, party identifiers, total votes, and margins |
| `statewise_results` | 543 | Constituency-level results with state identifiers |
| `states` | 36 | State/union territory lookup |
| `partywise_results` | 42 | Party names, IDs, seats won, and project-added alliance classification |

### Entity Relationship Diagram (ERD)

![India General Election 2024 relational database ERD](ERD/Election_Database_ERD.png)

### Logical Join Relationships

- `constituencywise_details.Constituency_ID` joins to `constituencywise_results.Constituency_ID`.
- `constituencywise_results.Party_ID` joins to `partywise_results.Party_ID`.
- `constituencywise_results.Parliament_Constituency` joins to `statewise_results.Parliament_Constituency`.
- `statewise_results.State_ID` joins to `states.State_ID`.

These illustrate **logical joins used in analysis**, not proof of enforced foreign-key constraints. The database is a relational model, not a formal star schema. Join cardinalities should be validated before using aggregate results.

## SQL Script Navigation

| File | Analysis |
| --- | --- |
| [01_Database_Setup.sql](MSSQL/01_Database_Setup.sql) | Database setup, import notes, and row counts |
| [02_Data_Exploration.sql](MSSQL/02_Data_Exploration.sql) | Explore five tables and their structures |
| [03_Total_Seats_Analysis.sql](MSSQL/03_Total_Seats_Analysis.sql) | National total and state-wise seats |
| [04_Alliance_Analysis.sql](MSSQL/04_Alliance_Analysis.sql) | NDA, I.N.D.I.A., OTHER classification and seat analysis |
| [05_Party_Performance_Analysis.sql](MSSQL/05_Party_Performance_Analysis.sql) | Party-wise performance in Maharashtra |
| [06_Constituency_Analysis.sql](MSSQL/06_Constituency_Analysis.sql) | Winning candidates and constituency runners-up |
| [07_Candidate_Vote_Analysis.sql](MSSQL/07_Candidate_Vote_Analysis.sql) | EVM and postal votes, top 10 EVM vote recipients |
| [08_State_Election_Summary.sql](MSSQL/08_State_Election_Summary.sql) | Maharashtra KPIs and alliance-wise seats |

## Key Findings

These figures are **outputs observed in this project's SQL result screenshots**. They should not be treated as independently verified official election totals.

### National Seat Distribution

- **543** parliamentary constituencies in the analyzed results.
- Uttar Pradesh: **80** seats, the highest state-wise figure.
- Maharashtra: **48** seats.
- West Bengal: **42** seats; Bihar: **40** seats; Tamil Nadu: **39** seats.

![Total parliamentary seats](Screenshots/01_Total_Seats.png)

![State-wise seats](Screenshots/02_Statewise_Seats.png)

### Alliance Performance

| Alliance classification | Seats won |
| --- | ---: |
| NDA | 292 |
| I.N.D.I.A. | 234 |
| OTHER | 17 |
| **Total** | **543** |

Alliance affiliation is based on the party-name lists classified within this project. Validate those lists when interpreting the results.

![Alliance performance](Screenshots/03_Alliance_Performance.png)

### Maharashtra Party Performance

| Party label | Seats won |
| --- | ---: |
| Indian National Congress (INC) | 13 |
| Bharatiya Janata Party (BJP) | 9 |
| Shiv Sena (Uddhav Balasaheb Thackrey) | 9 |
| Nationalist Congress Party Sharadchandra Pawar | 8 |
| Shiv Sena (SHS) | 7 |
| Independent (IND) | 1 |
| Nationalist Congress Party (NCP) | 1 |
| **Total** | **48** |

This is **party representation among winning constituencies**, not a count of all parties that contested.

![Maharashtra party performance](Screenshots/04_Party_Performance.png)

### Constituency Winners and Runners-Up

A CTE using `ROW_NUMBER() OVER (PARTITION BY Constituency_ID ORDER BY vote_total DESC)` ranked candidate vote totals within constituencies. Conditional aggregation presented the winner and runner-up side by side. The displayed output contains **48 Maharashtra constituencies**. Candidate rankings require validation for duplicate join matches and ties.

![Winners and runners-up in Maharashtra](Screenshots/05_Winning_Candidates.png)

### Top 10 EVM Vote Recipients by Constituency

The candidate vote analysis selects one top EVM vote recipient per constituency, then orders those leaders nationally and returns the top ten. This is a ranking of **EVM votes**, not necessarily overall winners based on combined votes.

![Top ten EVM vote recipients](Screenshots/06_Candidate_Vote_Analysis.png)

### Maharashtra Election Summary

| Metric | SQL output |
| --- | ---: |
| Parliamentary constituencies | 48 |
| Distinct candidate names | 1,114 |
| Distinct parties associated with winners | 7 |
| Combined EVM and postal votes | 57,179,133 |
| EVM votes | 56,969,710 |
| Postal votes | 209,423 |

**Sanity check:** 56,969,710 + 209,423 = **57,179,133**.

**Metric definitions:** `COUNT(DISTINCT Candidate)` measures distinct names rather than necessarily distinct candidate entries. The seven-party figure uses winner-party IDs and does **not** establish the number of parties that contested in Maharashtra. Vote totals assume the imported data and joins do not duplicate candidate records.

![Maharashtra election summary](Screenshots/07_Maharashtra_Election_Summary.png)

## Repository Structure

```text
India-General-Election-2024-SQL-Analysis-MSSQL/
├── README.md
├── MSSQL/
│   ├── 01_Database_Setup.sql
│   ├── 02_Data_Exploration.sql
│   ├── 03_Total_Seats_Analysis.sql
│   ├── 04_Alliance_Analysis.sql
│   ├── 05_Party_Performance_Analysis.sql
│   ├── 06_Constituency_Analysis.sql
│   ├── 07_Candidate_Vote_Analysis.sql
│   └── 08_State_Election_Summary.sql
├── ERD/
│   └── Election_Database_ERD.png
└── Screenshots/
    ├── 01_Total_Seats.png
    ├── 02_Statewise_Seats.png
    ├── 03_Alliance_Performance.png
    ├── 04_Party_Performance.png
    ├── 05_Winning_Candidates.png
    ├── 06_Candidate_Vote_Analysis.png
    └── 07_Maharashtra_Election_Summary.png
```

## How to Reproduce

1. Obtain the five election CSV tables from their original **Kaggle** publisher.
2. Create or select a Microsoft SQL Server database in SSMS, then import the tables. Check column names and inferred input data types.
3. Validate table counts, missing values, numeric vote fields, join cardinality, and party names before aggregation.
4. Review and execute the numbered scripts in `MSSQL/`. The alliance script introduces a `party_alliance` column used by later queries.
5. Compare query outputs with the results shown above. Your database name may differ from the illustrative one in the setup script.

## Dataset Attribution

- **Platform:** Kaggle. The exact dataset page and publisher have not yet been provided; add their proper attribution when available.
- **Tutorial inspiration:** Data Tutorials, India General Election Result Analysis 2024 SQL project.
- **Data files:** Not redistributed in this repository. Refer to the original publisher for access and license conditions.

## Notes and Limitations

- Project alliance labels are an analysis-time classification and depend on the included party mapping.
- The shown ERD documents join paths, not necessarily physical SQL Server key constraints.
- A seat count of 543 is reconciled by the provided screenshots, but this alone does not verify every independent data relationship or classification.
- Some screenshots reflect SQL output rather than a separately audited dataset. Findings should be interpreted with these definitions in mind.

## Author

**Vishal Thakare**  
GitHub: [vishalthakare101](https://github.com/vishalthakare101)
