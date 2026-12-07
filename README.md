# Pharmacy Data Warehouse

A SQL Server data warehouse for analyzing pharmacy sales, built as a star schema with a partitioned fact table and physical storage split across filegroups.

## Design

**Star schema**

- `Fact_Sales` — one row per sold item (date, customer, medicine, quantity)
- `Dim_Date` — date, weekday, month and semester
- `Dim_Customer` — customer name and gender
- `Dim_Medicine` — medicine name, active ingredient and supplier

**Physical design**

- Dimensions live on `FG_Dim`, primary-key indexes on `FG_Idx`
- `Fact_Sales` is partitioned by semester (`PartBySemester`, boundary 2024-06-30) across two filegroups, `FG_Fact_Part1` and `FG_Fact_Part2`

## Files

| File | What it does |
|---|---|
| `01_Database_Creation.sql` | Creates the `PharmacyDW` database (if missing), filegroups and files, dimension tables, primary keys, the partition function and scheme, and the partitioned fact table with foreign keys |
| `02_Data_Population_Procedures.sql` | Creates auxiliary tables with sample names, ingredients and suppliers, stored procedures that generate synthetic data, and runs them (every day of 2024, 100 customers, 100 medicines, 800 sales of 1–5 items each, 1–25 units per item) |
| `03_All_Analytical_Queries.sql` | Answers four business questions (below) |

## Business questions

1. Sales figures per weekday and per medication
2. Total quantity sold per medication per month
3. Quantity per active ingredient, by customer gender
4. Quantities sold by active ingredient and supplier

## How to run

1. Open the scripts in SQL Server Management Studio (or Azure Data Studio) on a SQL Server instance.
2. In `01_Database_Creation.sql`, check that the `FILENAME` paths match your SQL Server data directory (they point to the default `MSSQL14.MSSQLSERVER` folder).
3. Run the three scripts in order: `01` → `02` → `03`.

## Notes

- All data is synthetic and generated for the year 2024.
