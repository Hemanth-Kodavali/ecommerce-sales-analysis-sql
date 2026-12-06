# E-Commerce Sales Analysis Using SQL

This folder contains the SQL work organized from the original MySQL Workbench script.

## Folder structure

- `01_Database_Setup/` – database and table creation
- `02_Data_Loading/` – sample data inserts
- `03_Data_Validation/` – record counts and data-quality checks
- `04_Basic_SQL_Analysis/` – joins, aggregations, revenue, customer and product analysis
- `05_Advanced_SQL/` – CTEs and window functions such as RANK, DENSE_RANK, ROW_NUMBER, LAG and LEAD
- `06_Business_Insights/` – order status, monthly order counts and monthly AOV
- `original_all_queries_backup.sql` – unchanged copy of the original combined script

## Suggested execution order

Run the files in numerical order, using a MySQL schema/session where the database and sample data are available.

## Review notes

- The original script contains one incomplete standalone `RANK() OVER (...)` fragment after a completed customer-spending query. That fragment was excluded from the organized advanced SQL file and replaced with a comment. The complete customer-ranking queries later in the file are retained.
- The data-quality section contains checks for NULLs, duplicates and invalid values; these are validation queries, not automatic deletion or correction commands.
- Please review the scripts in MySQL Workbench before publishing them to GitHub, especially if you make further edits.
