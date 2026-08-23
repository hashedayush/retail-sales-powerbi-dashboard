USE retail_db;

-- Confirm no null values remain after import
SELECT
    SUM(CASE WHEN Sales IS NULL THEN 1 ELSE 0 END)    AS null_sales,
    SUM(CASE WHEN Profit IS NULL THEN 1 ELSE 0 END)   AS null_profit,
    SUM(CASE WHEN Quantity IS NULL THEN 1 ELSE 0 END) AS null_quantity,
    SUM(CASE WHEN Discount IS NULL THEN 1 ELSE 0 END) AS null_discount
FROM superstore;

-- Check total row count
SELECT COUNT(*) AS total_rows FROM superstore;

-- Preview the data
SELECT * FROM superstore LIMIT 10;

-- Total revenue, profit, and margin by region
SELECT
    Region,
    SUM(Sales)  AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS Profit_Margin_Pct
FROM superstore
GROUP BY Region
ORDER BY Total_Sales DESC;

-- Sales and profit by category
SELECT
    Category,
    SUM(Sales)    AS Total_Sales,
    SUM(Profit)   AS Total_Profit,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY Category
ORDER BY Total_Sales DESC;

-- Sales by customer segment
SELECT
    Segment,
    SUM(Sales)  AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Segment
ORDER BY Total_Sales DESC;

-- Top 10 states by sales
SELECT
    State,
    SUM(Sales) AS Total_Sales
FROM superstore
GROUP BY State
ORDER BY Total_Sales DESC
LIMIT 10;

-- Profit by sub-category, sorted ascending
SELECT
    Sub_Category,
    SUM(Sales)  AS Total_Sales,
    SUM(Profit) AS Total_Profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2) AS Profit_Margin_Pct
FROM superstore
GROUP BY Sub_Category
ORDER BY Total_Profit ASC;

-- Quantity sold by sub-category
SELECT
    Sub_Category,
    SUM(Quantity) AS Total_Quantity
FROM superstore
GROUP BY Sub_Category
ORDER BY Total_Quantity DESC;

-- Average discount vs. profit by sub-category
SELECT
    Sub_Category,
    ROUND(AVG(Discount) * 100, 1) AS Avg_Discount_Pct,
    SUM(Profit) AS Total_Profit
FROM superstore
GROUP BY Sub_Category
ORDER BY Avg_Discount_Pct DESC;

-- Region-wise breakdown of a single region (drillthrough validation)
-- Replace 'West' with any region to test
SELECT
    Category,
    Sub_Category,
    SUM(Sales)  AS Total_Sales,
    SUM(Profit) AS Total_Profit
FROM superstore
WHERE Region = 'West'
GROUP BY Category, Sub_Category
ORDER BY Total_Sales DESC;

-- Overall KPIs (matches Page 1 KPI cards)
SELECT
    COUNT(*)                                     AS Total_Orders,
    SUM(Sales)                                   AS Total_Sales,
    SUM(Profit)                                  AS Total_Profit,
    ROUND(SUM(Profit) / SUM(Sales) * 100, 2)     AS Profit_Margin_Pct,
    ROUND(AVG(Discount) * 100, 1)                AS Avg_Discount_Pct
FROM superstore;