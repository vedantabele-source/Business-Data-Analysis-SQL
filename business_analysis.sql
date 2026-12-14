
-- WEEK 3: BUSINESS DATA ANALYSIS USING SQL
-- Project: Business Data Analysis
-- Author: Vedant Bele

-- 1. Display all customers
SELECT * FROM Customers;

-- 2. Display all sales
SELECT * FROM Sales;

-- 3. Find sales above 20000
SELECT *
FROM Sales
WHERE amount > 20000;

-- 4. Sort sales by amount (highest first)
SELECT *
FROM Sales
ORDER BY amount DESC;

-- 5. Calculate total sales by product
SELECT product, SUM(amount) AS total_sales
FROM Sales
GROUP BY product;

-- 6. Calculate average sales
SELECT AVG(amount) AS average_sales
FROM Sales;

-- 7. Count total sales transactions
SELECT COUNT(*) AS total_transactions
FROM Sales;

-- 8. Join Customers and Sales tables
SELECT
    Customers.customer_name,
    Customers.city,
    Sales.product,
    Sales.amount,
    Sales.sale_date
FROM Customers
INNER JOIN Sales
ON Customers.customer_id = Sales.customer_id;

-- 9. Calculate total sales by customer
SELECT
    Customers.customer_name,
    SUM(Sales.amount) AS total_sales
FROM Customers
INNER JOIN Sales
ON Customers.customer_id = Sales.customer_id
GROUP BY Customers.customer_name;

-- 10. Find total business revenue
SELECT SUM(amount) AS total_revenue
FROM Sales;
