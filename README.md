# E-Commerce Sales Analysis Using SQL

## Project Overview
This project focuses on analyzing an E-Commerce business dataset using SQL and MySQL. The goal is to understand sales performance, customer purchasing behavior, product revenue, and order trends through SQL queries.

## Tools Used
- MySQL
- MySQL Workbench
- GitHub

## Database Structure
The project contains five tables:

1. **customers** – Customer details
2. **products** – Product information
3. **orders** – Order details and status
4. **order_items** – Products and quantities in each order
5. **payments** – Payment information

## SQL Concepts Used
- SELECT, WHERE, ORDER BY, LIMIT
- Aggregate Functions: COUNT, SUM, AVG, MIN, MAX
- GROUP BY and HAVING
- INNER JOIN and multiple-table JOINs
- Common Table Expressions (CTEs)
- UNION and UNION ALL
- Window Functions:
  - ROW_NUMBER()
  - RANK()
  - DENSE_RANK()
  - LAG()
  - LEAD()
- PARTITION BY
- Data Validation and Quality Checks

## Business Analysis
The project explores:

- Total sales revenue
- Monthly revenue trends
- Average Order Value (AOV)
- Top customers by spending
- Best-performing products
- Category-wise product rankings
- Order status distribution
- Repeat customers
- Month-over-month revenue growth

## Key Business Insights

- Total delivered revenue: **₹1,46,300**
- Total orders analyzed: **15**
- Delivered orders: **13**
- Cancelled orders: **1**
- Returned orders: **1**
- Highest revenue month: **January 2026**
- Highest revenue growth: **May 2026**
- Top revenue-generating products: **Laptop and Smartphone**

## Project Files

| File | Description |
|---|---|
| 01_create_database_and_tables.sql | Database and table creation |
| 02_insert_sample_data.sql | Sample data insertion |
| 03_data_validation.sql | Data quality checks |
| 04_joins_aggregations_and_sales_analysis.sql | Basic SQL analysis |
| 05_ctes_and_window_functions.sql | Advanced SQL analysis |
| 06_order_status_monthly_orders_and_aov.sql | Business insights |
| original_all_queries_backup.sql | Original SQL query backup |

## How to Run This Project

1. Download or clone this repository.
2. Open MySQL Workbench.
3. Connect to your MySQL server.
4. Execute the SQL files in the correct order.
5. Explore the queries and their results.

**Note:** If the database and tables already exist, do not execute the database setup and data insertion scripts again. Use the existing database and continue with the analysis files.

## Conclusion
This project demonstrates practical SQL skills in data analysis, data validation, customer spending analysis, product performance analysis, and business reporting.
## SQL Analysis Results

### 1. Monthly Revenue Analysis
![Monthly Revenue Analysis](./Screenshot%202026-12-06%20124618.png)

### 2. Product-wise Revenue Analysis
![Product Revenue Analysis](./Screenshot%202026-12-06%20125645.png)

### 3. Order Status Analysis
![Order Status Analysis](./Screenshot%202026-12-06%20125359.png)
