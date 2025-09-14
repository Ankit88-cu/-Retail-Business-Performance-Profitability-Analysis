-- STEP 1: Create Database

CREATE DATABASE IF NOT EXISTS Retail_business;
USE Retail_business;

SELECT * FROM supermarket;


SET SQL_SAFE_UPDATES = 0;

UPDATE supermarket
SET Date = STR_TO_DATE(Date, '%m/%d/%Y')
WHERE Date LIKE '%/%/%';

ALTER TABLE supermarket DROP COLUMN `gross margin percentage`;

-- Remove Duplicates
CREATE TABLE supermarket_cleaned AS
SELECT DISTINCT * FROM supermarket;


-- Business Analysis Queries
-- (a) Profit Margins by Product Category
SELECT `Product line`,
       ROUND(SUM(`gross income`),2) AS Total_Profit,
       ROUND(SUM(Total),2) AS Total_Sales,
       ROUND(SUM(`gross income`) / SUM(Total) * 100, 2) AS Profit_Margin_Percentage
FROM supermarket_cleaned
GROUP BY `Product line`
ORDER BY Profit_Margin_Percentage DESC;

-- (b) Monthly Sales Trend (Seasonality)
SELECT MONTH(Date) AS Month,
       ROUND(SUM(Total),2) AS Total_Sales,
       ROUND(SUM(`gross income`),2) AS Total_Profit
FROM supermarket_cleaned
GROUP BY MONTH(Date)
ORDER BY Month;


-- (c) Best & Worst Performing Branches
SELECT Branch,
       ROUND(SUM(Total),2) AS Total_Sales,
       ROUND(SUM(`gross income`),2) AS Total_Profit
FROM supermarket_cleaned
GROUP BY Branch
ORDER BY Total_Profit DESC;

-- (d) Fast vs. Slow Moving Products
SELECT `Product line`,
       SUM(Quantity) AS Total_Units_Sold,
       ROUND(AVG(`Unit price`),2) AS Avg_Price,
       ROUND(SUM(`gross income`),2) AS Total_Profit
FROM supermarket_cleaned
GROUP BY `Product line`
ORDER BY Total_Units_Sold DESC;


-- (e) Payment Method Preferences
SELECT Payment,
       COUNT(*) AS Transactions,
       ROUND(SUM(Total),2) AS Total_Sales
FROM supermarket_cleaned
GROUP BY Payment
ORDER BY Total_Sales DESC;


-- (f) Customer Type Contribution
SELECT `Customer type`,
       ROUND(SUM(Total),2) AS Total_Sales,
       ROUND(SUM(`gross income`),2) AS Total_Profit
FROM supermarket_cleaned
GROUP BY `Customer type`;





