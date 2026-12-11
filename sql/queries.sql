-- Superstore SQL analysis (SQLite, table: orders)

-- 1. Profit margin by region
SELECT region, ROUND(SUM(sales),0) AS total_sales, ROUND(SUM(profit),0) AS total_profit,
       ROUND(SUM(profit)*100.0/SUM(sales),1) AS margin_pct
FROM orders GROUP BY region ORDER BY margin_pct DESC;

-- 2. Profit by discount band
SELECT CASE WHEN discount = 0 THEN '1. No discount'
            WHEN discount <= 0.2 THEN '2. Up to 20%'
            WHEN discount <= 0.4 THEN '3. 21-40%'
            ELSE '4. Over 40%' END AS discount_band,
       COUNT(*) AS orders, ROUND(SUM(profit),0) AS total_profit
FROM orders GROUP BY discount_band ORDER BY discount_band;

-- 3. Top 10 customers by sales
SELECT customer_name, ROUND(SUM(sales),0) AS total_sales, ROUND(SUM(profit),0) AS total_profit
FROM orders GROUP BY customer_name ORDER BY total_sales DESC LIMIT 10;

-- 4. Year-over-year sales growth (window function LAG)
WITH yearly AS (SELECT year, ROUND(SUM(sales),0) AS sales FROM orders GROUP BY year)
SELECT year, sales, LAG(sales) OVER (ORDER BY year) AS prev_year_sales,
       ROUND((sales - LAG(sales) OVER (ORDER BY year))*100.0 / LAG(sales) OVER (ORDER BY year),1) AS growth_pct
FROM yearly;

-- 5. Sub-category profit ranking (window function RANK)
SELECT sub_category, ROUND(SUM(profit),0) AS total_profit,
       RANK() OVER (ORDER BY SUM(profit) DESC) AS profit_rank
FROM orders GROUP BY sub_category;
