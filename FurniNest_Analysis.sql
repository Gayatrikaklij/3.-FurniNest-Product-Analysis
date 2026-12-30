CREATE DATABASE FurniNestDB;

USE FurniNestDB;

SELECT name
FROM sys.databases;

SELECT TOP 10 *
FROM dbo.ikea;

SELECT COUNT(*) AS Total_Products
FROM dbo.ikea;

SELECT 
    category,
    COUNT(*) AS Total_Products
FROM dbo.ikea
GROUP BY category
ORDER BY Total_Products DESC;

SELECT
    category,
    AVG(price) AS Average_Price
FROM dbo.ikea
GROUP BY category
ORDER BY Average_Price DESC;

SELECT TOP 10
    name,
    category,
    price
FROM dbo.ikea
ORDER BY price DESC;

SELECT
    sellable_online,
    COUNT(*) AS Total_Products
FROM dbo.ikea
GROUP BY sellable_online;

SELECT
    AVG(price) AS Average_Price
FROM dbo.ikea;

SELECT
    old_price,
    COUNT(*) AS Total_Products
FROM dbo.ikea
GROUP BY old_price
ORDER BY Total_Products DESC;

SELECT
    category,
    MIN(price) AS Minimum_Price,
    MAX(price) AS Maximum_Price
FROM dbo.ikea
GROUP BY category
ORDER BY Maximum_Price DESC;

SELECT
    COUNT(*) AS Total_Products,
    SUM(CASE WHEN depth IS NULL THEN 1 ELSE 0 END) AS Missing_Depth,
    SUM(CASE WHEN height IS NULL THEN 1 ELSE 0 END) AS Missing_Height,
    SUM(CASE WHEN width IS NULL THEN 1 ELSE 0 END) AS Missing_Width
FROM dbo.ikea;

SELECT
    designer,
    COUNT(*) AS Total_Products
FROM dbo.ikea
GROUP BY designer
ORDER BY Total_Products DESC;

SELECT
    other_colors,
    COUNT(*) AS Total_Products
FROM dbo.ikea
GROUP BY other_colors;

SELECT DISTINCT old_price
FROM dbo.ikea
WHERE old_price LIKE '%pack%';



SELECT
    CASE
        WHEN old_price = 'No old price' THEN 'No Old Price'
        WHEN old_price LIKE '%pack%' THEN 'Pack Price'
        ELSE 'Old Price Available'
    END AS Price_Status,
    COUNT(*) AS Total_Products
FROM dbo.ikea
GROUP BY
    CASE
        WHEN old_price = 'No old price' THEN 'No Old Price'
        WHEN old_price LIKE '%pack%' THEN 'Pack Price'
        ELSE 'Old Price Available'
    END;


SELECT TOP 10 name, price
FROM dbo.ikea
ORDER BY price ASC;

SELECT
    MIN(price) AS Min_Price,
    MAX(price) AS Max_Price,
    AVG(price) AS Avg_Price
FROM dbo.ikea;