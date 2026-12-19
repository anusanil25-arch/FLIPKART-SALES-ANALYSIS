-- FLIPKART SALES ANALYSIS;

 CREATE DATABASE flipkart_sales_db;
 USE flipkart_sales_db;
 CREATE TABLE sales (
    `Order ID` VARCHAR(20) PRIMARY KEY,
    `Product Name` VARCHAR(100),
    Category VARCHAR(50),
    `Price (INR)` DECIMAL(12,2),
    `Quantity Sold` INT,
    `Total Sales (INR)` DECIMAL(14,2),
    `Order Date` DATE,
    `Payment Method` VARCHAR(50),
    `Customer Rating` DECIMAL(3,1),
    Month VARCHAR(20),
    Year INT,
    `Profit (INR)` DECIMAL(14,2),
    `Discount %` INT,
    `Customer Segment` VARCHAR(50),
    Region VARCHAR(30),
    `Month Number` INT,
    Quarter INT
);
SHOW TABLES;
DESCRIBE sales;
SELECT * FROM flipkart_sales LIMIT 10;
USE flipkart_sales_db;
SELECT * FROM sales LIMIT 10;
-- CONFIRM 1000 RECORD;
SELECT COUNT(*) AS Total_Records FROM sales;
SELECT
    SUM(`Total Sales (INR)`) AS Total_Revenue,
    SUM(`Profit (INR)`) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM sales;
USE flipkart_sales_db;

SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT `Order ID`) AS Unique_Orders
FROM sales;

USE flipkart_sales_db;

SELECT
    SUM(`Total Sales (INR)`) AS Total_Revenue,
    SUM(`Profit (INR)`) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    SUM(`Quantity Sold`) AS Total_Quantity_Sold,
    AVG(`Customer Rating`) AS Average_Rating
FROM sales;

SELECT
    SUM(`Total Sales (INR)`) /
    COUNT(DISTINCT `Order ID`) AS Average_Order_Value
FROM sales;


SELECT
    ROUND(
        SUM(`Profit (INR)`) /
        SUM(`Total Sales (INR)`) * 100,
        2
    ) AS Profit_Margin_Percentage
FROM sales;
 

-- STEP 3: MONTHLY SALES ANALYSIS

SELECT
    Year,
    `Month Number`,
    Month,
    SUM(`Total Sales (INR)`) AS Total_Revenue,
    SUM(`Profit (INR)`) AS Total_Profit,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM sales
GROUP BY
    Year,
    `Month Number`,
    Month
ORDER BY
    Year,
    `Month Number`;
    
  SELECT
    Year,
    Month,
    SUM(`Total Sales (INR)`) AS Total_Revenue
FROM sales
GROUP BY Year, `Month Number`, Month
ORDER BY Total_Revenue DESC
LIMIT 1;

  
  -- STEP 4: CATEGORY SALES ANALYSIS

SELECT
    Category,
    ROUND(SUM(`Total Sales (INR)`), 2) AS Total_Revenue,
    ROUND(SUM(`Profit (INR)`), 2) AS Total_Profit,
    SUM(`Quantity Sold`) AS Units_Sold,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM sales
GROUP BY Category
ORDER BY Total_Revenue DESC;


-- STEP 5: REGIONAL SALES ANALYSIS

SELECT
    Region,
    ROUND(SUM(`Total Sales (INR)`), 2) AS Total_Revenue,
    ROUND(SUM(`Profit (INR)`), 2) AS Total_Profit,
    SUM(`Quantity Sold`) AS Total_Quantity,
    COUNT(DISTINCT `Order ID`) AS Total_Orders
FROM sales
GROUP BY Region
ORDER BY Total_Revenue DESC;


SELECT
    Region,
    ROUND(SUM(`Profit (INR)`), 2) AS Total_Profit
FROM sales
GROUP BY Region
ORDER BY Total_Profit DESC
LIMIT 1;


-- STEP 6: CUSTOMER SEGMENT ANALYSIS

SELECT
    `Customer Segment`,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    SUM(`Quantity Sold`) AS Total_Quantity,
    ROUND(SUM(`Total Sales (INR)`), 2) AS Total_Revenue,
    ROUND(SUM(`Profit (INR)`), 2) AS Total_Profit,
    ROUND(AVG(`Customer Rating`), 2) AS Average_Rating
FROM sales
GROUP BY `Customer Segment`
ORDER BY Total_Revenue DESC;


SELECT
    `Customer Segment`,
    ROUND(
        SUM(`Total Sales (INR)`) /
        (SELECT SUM(`Total Sales (INR)`) FROM sales) * 100,
        2
    ) AS Revenue_Percentage
FROM sales
GROUP BY `Customer Segment`
ORDER BY Revenue_Percentage DESC;


-- STEP 7: PAYMENT METHOD ANALYSIS

SELECT
    `Payment Method`,
    COUNT(DISTINCT `Order ID`) AS Total_Orders,
    ROUND(
        SUM(`Total Sales (INR)`), 2
    ) AS Total_Revenue,
    ROUND(
        SUM(`Profit (INR)`), 2
    ) AS Total_Profit,
    ROUND(
        AVG(`Total Sales (INR)`), 2
    ) AS Average_Order_Value
FROM sales
GROUP BY `Payment Method`
ORDER BY Total_Revenue DESC;


SELECT
    `Payment Method`,
    COUNT(*) AS Total_Transactions
FROM sales
GROUP BY `Payment Method`
ORDER BY Total_Transactions DESC
LIMIT 1;

-- STEP 8: DISCOUNT AND PROFIT ANALYSIS

SELECT
    `Discount %`,
    COUNT(*) AS Total_Orders,
    ROUND(SUM(`Total Sales (INR)`), 2) AS Total_Revenue,
    ROUND(SUM(`Profit (INR)`), 2) AS Total_Profit,
    ROUND(AVG(`Profit (INR)`), 2) AS Average_Profit
FROM sales
GROUP BY `Discount %`
ORDER BY `Discount %`;


SELECT
    CASE
        WHEN `Discount %` <= 10 THEN 'Low Discount'
        WHEN `Discount %` <= 20 THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS Discount_Category,

    COUNT(*) AS Total_Orders,

    ROUND(SUM(`Total Sales (INR)`), 2) AS Total_Revenue,

    ROUND(SUM(`Profit (INR)`), 2) AS Total_Profit,

    ROUND(AVG(`Profit (INR)`), 2) AS Average_Profit

FROM sales

GROUP BY Discount_Category
ORDER BY Total_Revenue DESC;

SELECT
    `Discount %`,
    ROUND(SUM(`Profit (INR)`), 2) AS Total_Profit
FROM sales
GROUP BY `Discount %`
ORDER BY Total_Profit DESC
LIMIT 1;

-- STEP 9: TOP 10 PRODUCT ANALYSIS

SELECT
    `Product Name`,
    Category,
    SUM(`Quantity Sold`) AS Total_Quantity,
    ROUND(SUM(`Total Sales (INR)`), 2) AS Total_Revenue,
    ROUND(SUM(`Profit (INR)`), 2) AS Total_Profit
FROM sales
GROUP BY
    `Product Name`,
    Category
ORDER BY Total_Revenue DESC
LIMIT 10;


SELECT
    `Product Name`,
    Category,
    ROUND(SUM(`Profit (INR)`), 2) AS Total_Profit
FROM sales
GROUP BY
    `Product Name`,
    Category
ORDER BY Total_Profit DESC
LIMIT 10;


SELECT
    `Product Name`,
    SUM(`Quantity Sold`) AS Total_Quantity_Sold
FROM sales
GROUP BY `Product Name`
ORDER BY Total_Quantity_Sold DESC
LIMIT 10;

-- STEP 10.1: SALES PERFORMANCE CLASSIFICATION

SELECT
    `Order ID`,
    `Product Name`,
    `Total Sales (INR)`,

    CASE
        WHEN `Total Sales (INR)` >= 100000
            THEN 'High Sales'

        WHEN `Total Sales (INR)` >= 50000
            THEN 'Medium Sales'

        ELSE 'Low Sales'
    END AS Sales_Category

FROM sales
ORDER BY `Total Sales (INR)` DESC;


-- STEP 10.2: CATEGORY RANKING

SELECT
    Category,
    ROUND(SUM(`Total Sales (INR)`), 2) AS Total_Revenue,

    RANK() OVER (
        ORDER BY SUM(`Total Sales (INR)`) DESC
    ) AS Revenue_Rank

FROM sales
GROUP BY Category;

-- STEP 10.3: SUBQUERY ANALYSIS

SELECT
    `Order ID`,
    `Product Name`,
    `Total Sales (INR)`

FROM sales

WHERE `Total Sales (INR)` > (
    SELECT AVG(`Total Sales (INR)`)
    FROM sales
)

ORDER BY `Total Sales (INR)` DESC;

-- STEP 10.4: CUMULATIVE MONTHLY SALES

SELECT
    Year,
    `Month Number`,
    Month,

    SUM(`Total Sales (INR)`) AS Monthly_Revenue,

    SUM(SUM(`Total Sales (INR)`)) OVER (
        PARTITION BY Year
        ORDER BY `Month Number`
    ) AS Cumulative_Revenue

FROM sales

GROUP BY Year, `Month Number`, Month

ORDER BY Year, `Month Number`;


-- STEP 10.5: REGIONAL REVENUE CONTRIBUTION

SELECT
    Region,

    ROUND(
        SUM(`Total Sales (INR)`), 2
    ) AS Total_Revenue,

    ROUND(
        SUM(`Total Sales (INR)`) /
        (SELECT SUM(`Total Sales (INR)`) FROM sales) * 100,
        2
    ) AS Revenue_Percentage

FROM sales

GROUP BY Region

ORDER BY Total_Revenue DESC;


