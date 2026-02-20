# Pharmacy Data Warehouse

This project implements a data warehouse for analyzing pharmacy sales. It follows a multidimensional model with a star schema and partitioning.

## Files

- `01_create_database.sql` – Creates filegroups, files, dimension tables (`Dim_Date`, `Dim_Customer`, `Dim_Medicine`) and the fact table (`Fact_Sales`) with partition scheme.
- `02_auxiliary_tables.sql` – Creates and populates auxiliary tables used to generate random data.
- `03_stored_procedures.sql` – Stored procedures to populate dimensions and fact table.
- `04_populate_tables.sql` – Executes the procedures to load data.
- `05_analysis_queries.sql` – SQL queries answering the four business questions:
  1. Sales figures per weekday and per medication.
  2. Total quantity sold per medication per month.
  3. Quantity per active ingredient, by customer gender.
  4. Quantities sold by active ingredient and supplier.

## How to Run

1. Execute the scripts in the order listed above on a SQL Server instance.
2. Ensure the file paths in `01_create_database.sql` match your SQL Server data directory (they currently point to `C:\Program Files\Microsoft SQL Server\...`). Adjust if necessary.
3. The scripts assume a database named `20250439` – change it if needed.
4. After running, you can execute the analysis queries.

## Notes

- The data is synthetic and generated for the year 2024.
- The fact table is partitioned by semester using two filegroups.
