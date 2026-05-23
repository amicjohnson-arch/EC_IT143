/*
IT143 – Adventure Works Create Answers
Name: Michael Johnson
Database: AdventureWorks2022
*/
-- Q1
-- What are the top 5 most expensive products?

SELECT TOP 5
Name,
ListPrice
FROM Production.Product
ORDER BY ListPrice DESC;
-- Q2
-- Which employees were hired recently?

SELECT TOP 5
BusinessEntityID,
HireDate
FROM HumanResources.Employee
ORDER BY HireDate DESC;
-- Q3
-- Which customers made the most orders?

SELECT TOP 10
CustomerID,
COUNT(SalesOrderID) AS TotalOrders
FROM Sales.SalesOrderHeader
GROUP BY CustomerID
ORDER BY TotalOrders DESC;
-- Q4
-- Show products and their subcategories.

SELECT
p.Name,
ps.Name AS Subcategory
FROM Production.Product p
INNER JOIN Production.ProductSubcategory ps
ON p.ProductSubcategoryID = ps.ProductSubcategoryID;
-- Q5
-- Show total online sales by year.

SELECT
YEAR(OrderDate) AS SalesYear,
SUM(TotalDue) AS Revenue
FROM Sales.SalesOrderHeader
WHERE OnlineOrderFlag = 1
GROUP BY YEAR(OrderDate);
-- Q6
-- Which products made the most money in 2013?

SELECT TOP 10
p.Name,
SUM(sd.LineTotal) AS Revenue
FROM Sales.SalesOrderDetail sd
INNER JOIN Production.Product p
ON sd.ProductID = p.ProductID
INNER JOIN Sales.SalesOrderHeader sh
ON sd.SalesOrderID = sh.SalesOrderID
WHERE YEAR(sh.OrderDate) = 2013
GROUP BY p.Name
ORDER BY Revenue DESC;
-- Q7
-- Which tables contain ProductID?

SELECT
TABLE_NAME,
COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE COLUMN_NAME = 'ProductID';
-- Q8
-- Which tables contain ModifiedDate?

SELECT
TABLE_NAME,
COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE COLUMN_NAME = 'ModifiedDate';