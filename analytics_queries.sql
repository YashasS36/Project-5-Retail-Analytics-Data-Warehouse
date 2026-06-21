-- =====================================================
-- Retail Analytics Data Warehouse
-- Analytics Queries
-- =====================================================

-- 1. View Fact Sales Data

SELECT * FROM Fact_Sales;

-- =====================================================
-- 2. Total Revenue

SELECT
SUM(Revenue) AS Total_Revenue
FROM Fact_Sales;

-- =====================================================
-- 3. Total Orders

SELECT
COUNT(DISTINCT Sales_Key) AS Total_Orders
FROM Fact_Sales;

-- =====================================================
-- 4. Total Customers

SELECT
COUNT(DISTINCT Customer_Key) AS Total_Customers
FROM Fact_Sales;

-- =====================================================
-- 5. Average Order Value

SELECT
ROUND(
SUM(Revenue) / COUNT(DISTINCT Sales_Key),
2
) AS Average_Order_Value
FROM Fact_Sales;

-- =====================================================
-- 6. Monthly Revenue

SELECT
dt.Month,
SUM(fs.Revenue) AS Total_Revenue
FROM Fact_Sales fs
JOIN Dim_Time dt
ON fs.Time_Key = dt.Time_Key
GROUP BY dt.Month
ORDER BY dt.Month;

-- =====================================================
-- 7. Quarterly Revenue

SELECT
dt.Quarter,
SUM(fs.Revenue) AS Total_Revenue
FROM Fact_Sales fs
JOIN Dim_Time dt
ON fs.Time_Key = dt.Time_Key
GROUP BY dt.Quarter
ORDER BY dt.Quarter;

-- =====================================================
-- 8. Yearly Revenue

SELECT
dt.Year,
SUM(fs.Revenue) AS Total_Revenue
FROM Fact_Sales fs
JOIN Dim_Time dt
ON fs.Time_Key = dt.Time_Key
GROUP BY dt.Year
ORDER BY dt.Year;

-- =====================================================
-- 9. Top 5 Products by Revenue

SELECT
dp.Product_Name,
SUM(fs.Revenue) AS Revenue
FROM Fact_Sales fs
JOIN Dim_Products dp
ON fs.Product_Key = dp.Product_Key
GROUP BY dp.Product_Name
ORDER BY Revenue DESC
LIMIT 5;

-- =====================================================
-- 10. Category Wise Revenue

SELECT
dp.Category,
SUM(fs.Revenue) AS Revenue
FROM Fact_Sales fs
JOIN Dim_Products dp
ON fs.Product_Key = dp.Product_Key
GROUP BY dp.Category
ORDER BY Revenue DESC;

-- =====================================================
-- 11. Top 5 Customers by Revenue

SELECT
dc.Customer_Name,
SUM(fs.Revenue) AS Revenue
FROM Fact_Sales fs
JOIN Dim_Customers dc
ON fs.Customer_Key = dc.Customer_Key
GROUP BY dc.Customer_Name
ORDER BY Revenue DESC
LIMIT 5;

-- =====================================================
-- 12. Revenue by Region

SELECT
dc.Region,
SUM(fs.Revenue) AS Revenue
FROM Fact_Sales fs
JOIN Dim_Customers dc
ON fs.Customer_Key = dc.Customer_Key
GROUP BY dc.Region
ORDER BY Revenue DESC;

-- =====================================================
-- 13. Product Quantity Sold

SELECT
dp.Product_Name,
SUM(fs.Quantity) AS Total_Quantity_Sold
FROM Fact_Sales fs
JOIN Dim_Products dp
ON fs.Product_Key = dp.Product_Key
GROUP BY dp.Product_Name
ORDER BY Total_Quantity_Sold DESC;

-- =====================================================
-- 14. Customer Purchase Quantity

SELECT
dc.Customer_Name,
SUM(fs.Quantity) AS Total_Items_Purchased
FROM Fact_Sales fs
JOIN Dim_Customers dc
ON fs.Customer_Key = dc.Customer_Key
GROUP BY dc.Customer_Name
ORDER BY Total_Items_Purchased DESC;

-- =====================================================
-- 15. Revenue by City

SELECT
dc.City,
SUM(fs.Revenue) AS Revenue
FROM Fact_Sales fs
JOIN Dim_Customers dc
ON fs.Customer_Key = dc.Customer_Key
GROUP BY dc.City
ORDER BY Revenue DESC;

-- =====================================================
-- 16. Revenue by Month and Category

SELECT
dt.Month,
dp.Category,
SUM(fs.Revenue) AS Revenue
FROM Fact_Sales fs
JOIN Dim_Time dt
ON fs.Time_Key = dt.Time_Key
JOIN Dim_Products dp
ON fs.Product_Key = dp.Product_Key
GROUP BY dt.Month, dp.Category
ORDER BY dt.Month, Revenue DESC;

-- =====================================================
-- End of Analytics Queries
-- =====================================================
