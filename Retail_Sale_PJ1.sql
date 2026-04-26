/* ============================================================
   Project: Retail Sales Analysis using SQL
   Author: Shlok Jivtode
   Description:
   This SQL project analyzes retail sales data to identify sales
   trends, customer behavior, category performance, and time-based
   order patterns.
   ============================================================ */


/* ============================================================
   1. Database Selection
   ============================================================ */

SELECT *
FROM SQL_Retail_p1.retail_sales;


/* ============================================================
   2. Data Quality Checks
   ============================================================ */

-- Total number of records
SELECT COUNT(*) AS total_records
FROM retail_sales;

-- Check for missing transaction IDs
SELECT *
FROM retail_sales
WHERE transactions_id IS NULL;

-- Rename incorrect column name if needed
ALTER TABLE retail_sales
RENAME COLUMN quantiy TO quantity;

-- Check for missing values in important columns
SELECT *
FROM retail_sales
WHERE transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantity IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;


/* ============================================================
   3. Data Exploration
   ============================================================ */

-- Total number of sales transactions
SELECT COUNT(*) AS total_transactions
FROM retail_sales;

-- Total number of unique customers
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM retail_sales;

-- Number of unique customers by category
SELECT 
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category
ORDER BY unique_customers DESC;


/* ============================================================
   4. Business Analysis Questions
   ============================================================ */


/* Q1. Retrieve all sales made on 2022-11-05 */

SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';


/* Q2. Retrieve all Clothing transactions where total sale is greater
   than 10 during November 2022 */

SELECT *
FROM retail_sales
WHERE category = 'Clothing'
  AND total_sale > 10
  AND sale_date BETWEEN '2022-11-01' AND '2022-11-30';


/* Q3. Calculate total sales for each category */

SELECT 
    category,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;


/* Q4. Find the average age of customers who purchased items
   from the Beauty category */

SELECT 
    ROUND(AVG(age), 2) AS average_customer_age
FROM retail_sales
WHERE category = 'Beauty';


/* Q5. Find all transactions where total sale is greater than 1000 */

SELECT *
FROM retail_sales
WHERE total_sale > 1000
ORDER BY total_sale DESC;


/* Q6. Find the total number of transactions made by each gender
   in each category */

SELECT 
    gender,
    category,
    COUNT(transactions_id) AS total_transactions
FROM retail_sales
GROUP BY gender, category
ORDER BY category, gender;


/* Q7. Calculate the average sale for each month */

SELECT 
    YEAR(sale_date) AS sales_year,
    MONTH(sale_date) AS sales_month,
    ROUND(AVG(total_sale), 2) AS average_monthly_sale
FROM retail_sales
GROUP BY YEAR(sale_date), MONTH(sale_date)
ORDER BY sales_year, sales_month;


/* Q7 Part 2. Find the best-selling month in each year */

SELECT 
    sales_year,
    sales_month,
    total_monthly_sales
FROM (
    SELECT 
        YEAR(sale_date) AS sales_year,
        MONTH(sale_date) AS sales_month,
        SUM(total_sale) AS total_monthly_sales,
        RANK() OVER (
            PARTITION BY YEAR(sale_date)
            ORDER BY SUM(total_sale) DESC
        ) AS sales_rank
    FROM retail_sales
    GROUP BY YEAR(sale_date), MONTH(sale_date)
) ranked_months
WHERE sales_rank = 1;


/* Q8. Find the top 5 customers based on highest total sales */

SELECT 
    customer_id,
    SUM(total_sale) AS total_customer_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_customer_sales DESC
LIMIT 5;


/* Q9. Find the number of unique customers who purchased items
   from each category */

SELECT 
    category,
    COUNT(DISTINCT customer_id) AS unique_customers
FROM retail_sales
GROUP BY category
ORDER BY unique_customers DESC;


/* Q10. Create shifts and find the number of orders in each shift
   Morning: <= 12
   Afternoon: > 12 and <= 17
   Evening: > 17 */

SELECT 
    CASE 
        WHEN HOUR(sale_time) <= 12 THEN 'Morning Shift'
        WHEN HOUR(sale_time) > 12 AND HOUR(sale_time) <= 17 THEN 'Afternoon Shift'
        ELSE 'Evening Shift'
    END AS shift,
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY shift
ORDER BY total_orders DESC;

## Key Insights
/*
1.The analysis identified the total number of sales transactions and unique customers, giving a clear overview of business activity.
2.Category-level analysis showed which product categories generated the highest sales and attracted the most unique customers.
3.The Beauty category was analyzed separately to understand the average age of customers purchasing beauty-related products.
4.High-value transactions above 1000 were filtered to identify premium purchases and stronger revenue contributors.
5.Gender and category-based transaction analysis helped compare customer purchasing behavior across different product segments.
6.Monthly sales analysis showed average sales performance by month and helped identify the best-selling month in each year.
7.Top customer analysis highlighted the highest revenue-generating customers, which can support loyalty programs and targeted marketing.
8.Shift-based order analysis divided transactions into Morning, Afternoon, and Evening shifts to understand peak ordering periods.

## Conclusion

This project demonstrates how SQL can be used to clean, explore, and analyze retail sales data. 
The analysis covers customer behavior, product category performance, monthly sales trends,
 high-value transactions, and time-based order patterns. These insights can help businesses improve sales strategy,
 inventory planning, customer targeting, and operational decision-making.
 
 */