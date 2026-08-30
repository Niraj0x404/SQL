# Retail Sales Analysis

An end-to-end SQL project analyzing a retail sales dataset — from schema creation and data cleaning through to business-driven analysis.

## What's Covered

- **Schema setup** — creates the `sql_project_p2` database and `retail_sales` table.
- **Data cleaning** — identifies and checks for records with missing/null critical fields.
- **Data exploration** — total sales, unique customers, distinct product categories.

## Business Questions Answered

1. Sales made on a specific date
2. High-quantity Clothing transactions in a given month
3. Total sales and order count per category
4. Average age of customers buying Beauty products
5. Transactions above a sales threshold
6. Transaction counts by gender within each category
7. Average monthly sales, and the best-selling month per year (using window functions)
8. Top 5 customers by total spend
9. Unique customer count per category
10. Order volume by shift (Morning / Afternoon / Evening)

## Tech Used

- MySQL syntax (CTEs, `RANK() OVER (...)`, date/time functions)

## How to Use

Run `Retail-Sales-Analysis.sql` top to bottom against a MySQL instance. It creates the database/table and then walks through cleaning, exploration, and analysis queries in order.
