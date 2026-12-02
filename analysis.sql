-- Query 1: Sales, Profit, and Profit Margin by Category & Sub-Category
SELECT 
    Category,
    Sub_Category,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit,
    ROUND((SUM(Profit) / SUM(Sales)) * 100, 2) AS Profit_Margin_Pct
FROM superstore
GROUP BY Category, Sub_Category
ORDER BY Total_Profit ASC;
-- Query 2: Impact of Discounting on Table Profitability by Region
SELECT 
    Region,
    COUNT(*) AS Order_Count,
    ROUND(AVG(Discount) * 100, 1) AS Avg_Discount_Pct,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
WHERE Sub_Category = 'Tables'
GROUP BY Region
ORDER BY Total_Profit ASC;
-- Query 3: Top 5 Loss-Making States
SELECT 
    State,
    ROUND(SUM(Sales), 2) AS Total_Sales,
    ROUND(SUM(Profit), 2) AS Total_Profit
FROM superstore
GROUP BY State
HAVING SUM(Profit) < 0
ORDER BY Total_Profit ASC
LIMIT 5;
