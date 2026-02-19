-- Total Sales
SELECT SUM(Sales) FROM sales;

-- Region Ranking
SELECT 
Region,
ROUND(SUM(Profit),2) AS Total_Profit,
RANK() OVER (ORDER BY SUM(Profit) DESC) AS Profit_Rank
FROM sales
GROUP BY Region;

-- YoY Growth
SELECT 
Order_Year,
SUM(Sales) AS Total_Sales,
LAG(SUM(Sales)) OVER (ORDER BY Order_Year) AS Previous_Year_Sales,
ROUND(
    (SUM(Sales) - LAG(SUM(Sales)) OVER (ORDER BY Order_Year))
    / LAG(SUM(Sales)) OVER (ORDER BY Order_Year) * 100, 2
) AS YoY_Growth_Percentage
FROM sales
GROUP BY Order_Year;

-- Category Contribution
SELECT 
Category,
ROUND(SUM(Sales) * 100 / (SELECT SUM(Sales) FROM sales),2) AS Contribution_Percentage
FROM sales
GROUP BY Category;

-- Top Product Per Year
SELECT *
FROM (
    SELECT 
        Order_Year,
        Product_Name,
        SUM(Sales) AS Total_Sales,
        RANK() OVER (PARTITION BY Order_Year ORDER BY SUM(Sales) DESC) AS Rank_In_Year
    FROM sales
    GROUP BY Order_Year, Product_Name
) ranked
WHERE Rank_In_Year = 1;
