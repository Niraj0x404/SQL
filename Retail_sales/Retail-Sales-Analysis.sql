CREATE DATABASE IF NOT EXISTS sql_project_p2;

USE sql_project_p2;

CREATE TABLE retail_sales
(
    transaction_id INT PRIMARY KEY,
    sale_date DATE,
    sale_time TIME,
    customer_id INT,
    gender VARCHAR(15),
    age INT,
    category VARCHAR(15),
    quantity INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT
);

SELECT COUNT(*) AS total_records
FROM retail_sales;
-- Check Data

SELECT *
FROM retail_sales
LIMIT 10;

SELECT COUNT(*) AS total_records
FROM retail_sales;


-- Data Cleaning

SELECT *
FROM retail_sales
WHERE
    transaction_id IS NULL
    OR sale_date IS NULL
    OR sale_time IS NULL
    OR gender IS NULL
    OR category IS NULL
    OR quantity IS NULL
    OR cogs IS NULL
    OR total_sale IS NULL;


-- Data Exploration

SELECT COUNT(*) AS total_sales
FROM retail_sales;

SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales;

SELECT DISTINCT category
FROM retail_sales;


-- Q1. Sales made on 2022-11-05

SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';


-- Q2. Clothing transactions with quantity more than 10
-- in November 2022

SELECT *
FROM retail_sales
WHERE category = 'Clothing'
    AND quantity > 10
    AND sale_date >= '2022-11-01'
    AND sale_date < '2022-12-01';


-- Q3. Total sales for each category

SELECT
    category,
    SUM(total_sale) AS net_sales,
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY category
ORDER BY net_sales DESC;


-- Q4. Average age of customers who purchased Beauty products

SELECT
    ROUND(AVG(age), 2) AS average_age
FROM retail_sales
WHERE category = 'Beauty';


-- Q5. Transactions where total sale is greater than 1000

SELECT *
FROM retail_sales
WHERE total_sale > 1000
ORDER BY total_sale DESC;


-- Q6. Number of transactions by gender in each category

SELECT
    category,
    gender,
    COUNT(transaction_id) AS total_transactions
FROM retail_sales
GROUP BY category, gender
ORDER BY category, gender;


-- Q7. Average sale for each month

SELECT
    YEAR(sale_date) AS year,
    MONTH(sale_date) AS month,
    ROUND(AVG(total_sale), 2) AS average_sale
FROM retail_sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY year, month;


-- Q7. Best selling month in each year

WITH monthly_sales AS
(
    SELECT
        YEAR(sale_date) AS year,
        MONTH(sale_date) AS month,
        AVG(total_sale) AS average_sale
    FROM retail_sales
    GROUP BY YEAR(sale_date), MONTH(sale_date)
),
ranked_months AS
(
    SELECT
        year,
        month,
        ROUND(average_sale, 2) AS average_sale,
        RANK() OVER
        (
            PARTITION BY year
            ORDER BY average_sale DESC
        ) AS month_rank
    FROM monthly_sales
)
SELECT
    year,
    month,
    average_sale
FROM ranked_months
WHERE month_rank = 1
ORDER BY year;


-- Q8. Top 5 customers based on highest total sales

SELECT
    customer_id,
    ROUND(SUM(total_sale), 2) AS total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;


-- Q9. Number of unique customers in each category

SELECT
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category
ORDER BY unique_customers DESC;


-- Q10. Number of orders in each shift

WITH hourly_sales AS
(
    SELECT
        transaction_id,
        sale_time,
        CASE
            WHEN HOUR(sale_time) < 12 THEN 'Morning'
            WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END AS shift
    FROM retail_sales
)
SELECT
    shift,
    COUNT(*) AS total_orders
FROM hourly_sales
GROUP BY shift
ORDER BY
    CASE
        WHEN shift = 'Morning' THEN 1
        WHEN shift = 'Afternoon' THEN 2
        WHEN shift = 'Evening' THEN 3
    END;