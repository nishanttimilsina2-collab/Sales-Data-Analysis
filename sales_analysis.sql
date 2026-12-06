-- Sales Data Analysis | SQL & Excel Portfolio Project
-- SQLite | 12 fictional sample transactions
-- WARNING: Run in a new practice database. This resets the Sales table.

-- SECTION A: Database setup
-- RECREATED SAMPLE DATASET (not recovered original records)
DROP TABLE IF EXISTS Sales;
CREATE TABLE Sales (
    Order_ID INTEGER PRIMARY KEY,
    Product TEXT,
    Category TEXT,
    Region TEXT,
    Salesperson TEXT,
    Quantity INTEGER,
    Unit_Price REAL
);

INSERT INTO Sales (Order_ID, Product, Category, Region, Salesperson, Quantity, Unit_Price) VALUES
(1, 'Laptop', 'Electronics', 'North', 'John', 3, 800),
(2, 'Phone', 'Electronics', 'South', 'Sarah', 5, 600),
(3, 'Tablet', 'Electronics', 'East', 'Mike', 2, 400),
(4, 'Desk', 'Furniture', 'West', 'Emily', 2, 350),
(5, 'Chair', 'Furniture', 'North', 'John', 4, 150),
(6, 'Phone', 'Electronics', 'North', 'Sarah', 3, 600),
(7, 'Laptop', 'Electronics', 'East', 'Mike', 1, 800),
(8, 'Desk', 'Furniture', 'South', 'Emily', 3, 350),
(9, 'Tablet', 'Electronics', 'West', 'John', 4, 400),
(10, 'Chair', 'Furniture', 'East', 'Sarah', 5, 150),
(11, 'Phone', 'Electronics', 'West', 'Mike', 2, 600),
(12, 'Laptop', 'Electronics', 'South', 'John', 2, 800);


-- SECTION B: Analysis queries (run individually to inspect results)
-- 1. Total sales revenue
SELECT SUM(Quantity * Unit_Price) AS Total_Revenue
FROM Sales;

-- 2. Revenue by product
SELECT Product, SUM(Quantity * Unit_Price) AS Total_Revenue
FROM Sales
GROUP BY Product
ORDER BY Total_Revenue DESC;

-- 3. Highest revenue product
SELECT Product, SUM(Quantity * Unit_Price) AS Total_Revenue
FROM Sales
GROUP BY Product
ORDER BY Total_Revenue DESC
LIMIT 1;

-- 4. Revenue by region
SELECT Region, SUM(Quantity * Unit_Price) AS Total_Revenue
FROM Sales
GROUP BY Region
ORDER BY Total_Revenue DESC;

-- 5. Revenue by salesperson
SELECT Salesperson, SUM(Quantity * Unit_Price) AS Total_Revenue
FROM Sales
GROUP BY Salesperson
ORDER BY Total_Revenue DESC;

-- 6. Revenue by category
SELECT Category, SUM(Quantity * Unit_Price) AS Total_Revenue
FROM Sales
GROUP BY Category
ORDER BY Total_Revenue DESC;

-- 7. Units sold by product
SELECT Product, SUM(Quantity) AS Total_Units
FROM Sales
GROUP BY Product
ORDER BY Total_Units DESC;

-- 8. Top salesperson by units sold
SELECT Salesperson, SUM(Quantity) AS Total_Units
FROM Sales
GROUP BY Salesperson
ORDER BY Total_Units DESC
LIMIT 1;

-- 9. Products with more than 8 units sold
SELECT Product, SUM(Quantity) AS Total_Units
FROM Sales
GROUP BY Product
HAVING SUM(Quantity) > 8
ORDER BY Total_Units DESC;

-- 10. Average unit price by product
SELECT Product, AVG(Unit_Price) AS Average_Price
FROM Sales
GROUP BY Product
ORDER BY Average_Price DESC;

-- 11. Number of transactions by product
SELECT Product, COUNT(*) AS Total_Transactions
FROM Sales
GROUP BY Product
ORDER BY Total_Transactions DESC;

-- 12. Number of transactions by region
SELECT Region, COUNT(*) AS Total_Transactions
FROM Sales
GROUP BY Region
ORDER BY Total_Transactions DESC;

-- 13. Products with revenue greater than 2000
SELECT Product, SUM(Quantity * Unit_Price) AS Total_Revenue
FROM Sales
GROUP BY Product
HAVING SUM(Quantity * Unit_Price) > 2000
ORDER BY Total_Revenue DESC;

