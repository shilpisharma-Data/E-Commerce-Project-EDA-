-- Exploratory Data Analysis

-- Database Creation
CREATE DATABASE ecommerce_project;
USE ecommerce_project;

-- Cleaning Data

-- Remove rows with missing customer ID
DELETE FROM ecommerce_data
WHERE CustomerID IS NULL;

-- Remove rows with zero price
DELETE FROM ecommerce_data
WHERE UnitPrice = 0;

  UPDATE ecommerce_data
SET CustomerID = NULL
WHERE CustomerID = '';

-- Describing Table
DESCRIBE ecommerce_data;

-- Basic Metrics

-- Total Revenue
SELECT SUM(Quantity * UnitPrice) AS total_revenue
FROM ecommerce_data;

-- Total number of orders
SELECT COUNT(DISTINCT InvoiceNo) AS total_orders
FROM ecommerce_data;

-- Total customers
SELECT COUNT(DISTINCT CustomerID) AS total_customers
FROM ecommerce_data;

-- Total products
SELECT COUNT(DISTINCT StockCode) AS total_products
FROM ecommerce_data;

-- Top Products & Revenue Contribution 

-- Top 10 products by revenue

SELECT Description,
       SUM(Quantity * UnitPrice) AS revenue
FROM ecommerce_data
GROUP BY Description
ORDER BY revenue DESC
LIMIT 10;

-- Top 10 products by quantity sold
SELECT Description,
       SUM(Quantity) AS total_sold
FROM ecommerce_data
GROUP BY Description
ORDER BY total_sold DESC
LIMIT 10;


-- Revenue by Country
SELECT Country, SUM(Quantity * UnitPrice) AS revenue
FROM ecommerce_data
GROUP BY Country
ORDER BY revenue DESC;


-- Sales Trend Over Time

-- Monthly Sales Trend

SELECT InvoiceDate
FROM ecommerce_data
LIMIT 10;


SET SQL_SAFE_UPDATES = 0;

UPDATE ecommerce_data
SET InvoiceDate = STR_TO_DATE(InvoiceDate, '%d-%m-%Y %H:%i')
WHERE InvoiceDate IS NOT NULL;

-- -- Add a clean datetime column
ALTER TABLE ecommerce_data ADD COLUMN InvoiceDateClean DATETIME;

--  Convert InvoiceDate to InvoiceDateClean
UPDATE ecommerce_data
SET InvoiceDateClean = STR_TO_DATE(InvoiceDate, '%m/%d/%Y %H:%i')
WHERE InvoiceDate LIKE '__/__/____ %:%';


SELECT InvoiceDate, InvoiceDateClean
FROM ecommerce_data
LIMIT 20;

-- Monthly sales trends

SELECT 
    DATE_FORMAT(month_start, '%M %Y') AS month,
    total_items_sold,
    revenue
FROM (
    SELECT 
        SUM(Quantity) AS total_items_sold,
        SUM(Quantity * UnitPrice) AS revenue,
        DATE_FORMAT(InvoiceDateClean, '%Y-%m-01') AS month_start
    FROM ecommerce_data
    WHERE InvoiceDateClean IS NOT NULL
    GROUP BY DATE_FORMAT(InvoiceDateClean, '%Y-%m-01')
) AS monthly
ORDER BY month_start;


-- Average Order Value (AOV)

SELECT InvoiceNo, SUM(Quantity * UnitPrice) AS order_total
FROM ecommerce_data
GROUP BY InvoiceNo;

-- Average order value
SELECT AVG(order_total) AS avg_order_value
FROM (
    SELECT InvoiceNo, SUM(Quantity * UnitPrice) AS order_total
    FROM ecommerce_data
    GROUP BY InvoiceNo
) t;


--- Top Customers by Revenue

SELECT CustomerID, SUM(Quantity * UnitPrice) AS total_spent
FROM ecommerce_data
WHERE CustomerID IS NOT NULL AND CustomerID != ''
GROUP BY CustomerID
ORDER BY total_spent DESC
LIMIT 10;

-- Product Returns Analysis 

SELECT 
    Description AS product_name,
    ABS(SUM(Quantity)) AS total_returned,
    ABS(SUM(Quantity * UnitPrice)) AS revenue_lost
FROM ecommerce_data
WHERE Quantity < 0
  AND Description IS NOT NULL
  AND TRIM(Description) != ''
  AND Description NOT IN ('?', 'check', 'Incorrect stock entry.', 
                          'Unsaleable, destroyed.', 
                          'Printing smudges/thrown away')
GROUP BY Description
ORDER BY total_returned DESC
LIMIT 10;

-- Revenue per Customer
SELECT 
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    SUM(Quantity * UnitPrice) AS total_spent
FROM ecommerce_data
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY total_spent DESC
LIMIT 10;


-- Remove rows without product description

DELETE FROM ecommerce_data
WHERE Description IS NULL OR TRIM(Description) = '';

