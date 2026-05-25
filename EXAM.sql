CREATE DATABASE SalesDB;
USE SalesDB;
CREATE TABLE RegionalSales2025 (
    OrderID INT PRIMARY KEY,
    Date DATE,
    CustomerID INT,
    Region VARCHAR(50),
    ProductName VARCHAR(100),
    Category VARCHAR(50),
    Quantity INT,
    UnitPrice DECIMAL(10,2),
    TotalAmount DECIMAL(10,2),
    OrderStatus VARCHAR(50),
    SalesAgent VARCHAR(100)
);

INSERT INTO RegionalSales2025 
(OrderID, Date, CustomerID, Region, ProductName, Category, Quantity, UnitPrice, TotalAmount, OrderStatus, SalesAgent)
VALUES
(1001, '2025-01-05', 201, 'East', 'Laptop', 'Electronics', 2, 50000, 100000, 'Completed', 'Raj Patel'),

(1002, '2025-01-10', 202, 'West', 'Mobile', 'Electronics', 3, 20000, 60000, 'Completed', 'Amit Shah'),

(1003, '2025-01-15', 203, 'North', 'Chair', 'Furniture', 5, 3000, 15000, 'Returned', 'Priya Mehta'),

(1004, '2025-01-20', 204, 'South', 'Table', 'Furniture', 2, 7000, 14000, 'Cancelled', 'Raj Patel'),

(1005, '2025-02-01', 205, 'East', 'Shirt', 'Clothing', 10, 1500, 15000, 'Completed', 'Amit Shah'),

(1006, '2025-02-05', 206, 'West', 'Jeans', 'Clothing', 8, 2500, 20000, 'Completed', 'Priya Mehta'),

(1007, '2025-02-10', 207, 'North', 'TV', 'Electronics', 1, 45000, 45000, 'Returned', 'Raj Patel'),

(1008, '2025-02-15', 208, 'South', 'Sofa', 'Furniture', 1, 25000, 25000, 'Completed', 'Amit Shah'),

(1009, '2025-03-01', 209, 'East', 'Watch', 'Accessories', 4, 5000, 20000, 'Cancelled', 'Priya Mehta'),

(1010, '2025-03-05', 210, 'West', 'Headphones', 'Electronics', 6, 3000, 18000, 'Completed', 'Raj Patel'),

(1011, '2025-03-08', 211, 'North', 'Shoes', 'Clothing', 7, 2000, 14000, 'Completed', 'Amit Shah'),

(1012, '2025-03-12', 212, 'South', 'AC', 'Electronics', 2, 35000, 70000, 'Returned', 'Priya Mehta'),

(1013, '2025-03-18', 213, 'East', 'Dining Table', 'Furniture', 1, 30000, 30000, 'Completed', 'Raj Patel'),

(1014, '2025-03-20', 214, 'West', 'Jacket', 'Clothing', 5, 4000, 20000, 'Completed', 'Amit Shah'),

(1015, '2025-03-25', 215, 'South', 'Laptop', 'Electronics', 1, 55000, 55000, 'Cancelled', 'Priya Mehta');

SELECT * FROM RegionalSales2025;

-- 1 Query 
SELECT 
    MONTH(Date) AS MonthNo,
    MONTHNAME(Date) AS MonthName,
    SUM(TotalAmount) AS TotalSales
FROM RegionalSales2025
GROUP BY MONTH(Date), MONTHNAME(Date)
ORDER BY MonthNo;

-- Query 2
SELECT 
    Region,
    ROUND(
        SUM(CASE 
            WHEN OrderStatus IN ('Cancelled','Returned') 
            THEN 1 ELSE 0 
        END) * 100.0 / COUNT(*), 2
    ) AS LossPercentage
FROM RegionalSales2025
GROUP BY Region;
-- Query 3
SELECT 
    Region,
    SUM(TotalAmount) AS RevenueLoss
FROM RegionalSales2025
WHERE OrderStatus IN ('Cancelled','Returned')
GROUP BY Region
ORDER BY RevenueLoss DESC
LIMIT 3;

-- Query 4
SELECT 
    Category,
    ROUND(AVG(TotalAmount),2) AS AvgOrderValue
FROM RegionalSales2025
GROUP BY Category;

-- Query 5
SELECT 
    SalesAgent,
    SUM(TotalAmount) AS TotalCompletedSales
FROM RegionalSales2025
WHERE OrderStatus = 'Completed'
GROUP BY SalesAgent
ORDER BY TotalCompletedSales DESC
LIMIT 5;

-- Query 6
SELECT 
    Category,
    SUM(TotalAmount) AS TotalSales,
    ROUND(
        SUM(TotalAmount) * 100.0 /
        (SELECT SUM(TotalAmount) FROM RegionalSales2025),
        2
    ) AS ContributionPercentage
FROM RegionalSales2025
GROUP BY Category;

-- Query 7
SELECT 
    CustomerID,
    COUNT(*) AS ReturnCount
FROM RegionalSales2025
WHERE OrderStatus = 'Returned'
GROUP BY CustomerID
HAVING COUNT(*) >= 3
ORDER BY ReturnCount DESC;
