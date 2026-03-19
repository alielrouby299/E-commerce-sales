-- Create a new database called Project6
CREATE DATABASE Project6;
USE Project6;


-- Select all data from ecommerce_sales_data table
SELECT *
FROM ecommerce_sales_data;


-- Select top 10 records
SELECT TOP 10 *
FROM ecommerce_sales_data;


-- Count total transactions
SELECT COUNT(*) AS TotalTransactions
FROM ecommerce_sales_data;


-- Count total unique customers
SELECT COUNT(DISTINCT CustomerID) AS Total_customer
FROM ecommerce_sales_data;


-- Sum total quantity sold
SELECT SUM(Quantity) AS total_quantity
FROM ecommerce_sales_data;


-- Get all data ordered by latest TransactionDate
SELECT *
FROM dbo.ecommerce_sales_data
ORDER BY TransactionDate DESC;


-- Get all data ordered by highest Price
SELECT *
FROM ecommerce_sales_data
ORDER BY Price DESC;


-- Filter rows where ProductCategory is Electronics, Clothing, or Books
SELECT *
FROM ecommerce_sales_data
WHERE ProductCategory IN ('Electronics', 'Clothing', 'Books');


-- Get distinct CustomerLocation starting with 'C'
SELECT DISTINCT CustomerLocation
FROM ecommerce_sales_data
WHERE CustomerLocation LIKE 'C%';


-- Top 5 most expensive orders after discount
SELECT TOP 5 *
FROM ecommerce_sales_data
ORDER BY Quantity * Price * (1 - Discount) DESC;


-- Top 5 least expensive orders after discount
SELECT TOP 5 *
FROM ecommerce_sales_data
ORDER BY Quantity * Price * (1 - Discount) ASC;


-- Select TransactionID, Price, PaymentMethod
SELECT TransactionID, Price, PaymentMethod
FROM ecommerce_sales_data;


-- Select CustomerID, Quantity, CustomerLoyaltyScore
SELECT CustomerID, Quantity, CustomerLoyaltyScore
FROM ecommerce_sales_data;


-- List all unique ProductCategory
SELECT DISTINCT ProductCategory  
FROM ecommerce_sales_data;  


-- List all unique PaymentMethod
SELECT DISTINCT PaymentMethod  
FROM ecommerce_sales_data;  


-- Filter customers under 23 years old
SELECT *
FROM ecommerce_sales_data
WHERE CustomerAge < 23;


-- Filter orders with Quantity greater than 2
SELECT *
FROM ecommerce_sales_data
WHERE Quantity > 2;


-- Filter orders with Price less than 20
SELECT *
FROM ecommerce_sales_data
WHERE Price < 20;


-- Filter orders for female customers
SELECT *
FROM ecommerce_sales_data
WHERE CustomerGender = 'female';


-- Select CustomerID, ProductCategory, Quantity, PaymentMethod for PayPal users
SELECT CustomerID, ProductCategory, Quantity, PaymentMethod
FROM ecommerce_sales_data
WHERE PaymentMethod = 'PayPal';


-- Filter orders with Price between 20 and 30
SELECT *
FROM ecommerce_sales_data
WHERE Price BETWEEN 20 AND 30;


-- Calculate total revenue
SELECT SUM(Quantity * Price * (1 - Discount)) AS TotalRevenue
FROM ecommerce_sales_data;


-- Revenue by ProductCategory
SELECT ProductCategory,
       SUM(Quantity * Price * (1 - Discount)) AS RevenueByCategory
FROM ecommerce_sales_data
GROUP BY ProductCategory
ORDER BY RevenueByCategory DESC;


-- Average order value
SELECT AVG(Quantity * Price * (1 - Discount)) AS AvgOrderValue
FROM ecommerce_sales_data;


-- Top 10 customers by total spent
SELECT TOP 10 CustomerID, CustomerLocation, CustomerGender,
       SUM(Quantity * Price * (1 - Discount)) AS TotalSpent
FROM ecommerce_sales_data
GROUP BY CustomerID, CustomerLocation, CustomerGender
ORDER BY TotalSpent DESC;


-- Average age and unique customers by gender
SELECT CustomerGender,
       AVG(CustomerAge) AS AvgAge,
       COUNT(DISTINCT CustomerID) AS UniqueCustomers
FROM ecommerce_sales_data
GROUP BY CustomerGender;


-- Number of sales, revenue, and loyalty by CustomerLocation
SELECT CustomerLocation,
       COUNT(TransactionID) AS NumberOfSales,
       SUM(Quantity * Price * (1 - Discount)) AS TotalRevenue,
       AVG(CustomerLoyaltyScore) AS AvgLoyaltyScore
FROM ecommerce_sales_data
GROUP BY CustomerLocation
ORDER BY TotalRevenue DESC;


-- Daily transactions and revenue
SELECT CAST(TransactionDate AS DATE) AS SaleDate,
       COUNT(TransactionID) AS TransactionsCount,
       SUM(Quantity * Price * (1 - Discount)) AS DailyRevenue
FROM ecommerce_sales_data
GROUP BY CAST(TransactionDate AS DATE)
ORDER BY SaleDate;


-- Monthly revenue by year and month
SELECT YEAR(TransactionDate) AS Year,
       MONTH(TransactionDate) AS Month,
       SUM(Quantity * Price * (1 - Discount)) AS MonthlyRevenue
FROM ecommerce_sales_data
GROUP BY YEAR(TransactionDate), MONTH(TransactionDate)
ORDER BY Year, Month;


-- Count usage of PaymentMethod by CustomerIncomeGroup
SELECT CustomerIncomeGroup,
       PaymentMethod,
       COUNT(*) AS UsageCount
FROM ecommerce_sales_data
GROUP BY CustomerIncomeGroup, PaymentMethod
ORDER BY CustomerIncomeGroup, UsageCount DESC;


-- Orders with Discount greater than 20%
SELECT *
FROM ecommerce_sales_data
WHERE Discount > 0.20
ORDER BY Discount DESC;


-- PaymentMethod usage by customers under 30
SELECT PaymentMethod,
       COUNT(*) AS TransactionsByYoung
FROM ecommerce_sales_data
WHERE CustomerAge < 30
GROUP BY PaymentMethod
ORDER BY TransactionsByYoung DESC;


-- Rank products by total units sold
SELECT ProductID, ProductCategory,
       SUM(Quantity) AS TotalUnitsSold,
       RANK() OVER (ORDER BY SUM(Quantity) DESC) AS SalesRank
FROM ecommerce_sales_data
GROUP BY ProductID, ProductCategory
ORDER BY SalesRank;