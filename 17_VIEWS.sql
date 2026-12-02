--VIEWS

--find the running total of sales for each month

WITH CTE_MONTHLY_SUMMARY AS (
SELECT 
DATETRUNC(MONTH , OrderDate) OrderMonth ,
SUM(Sales) totalSales ,
COUNT(OrderID) totalOrders ,
SUM(Quantity) TotalQuantity
FROM Sales.Orders
GROUP BY DATETRUNC(MONTH , OrderDate) )
SELECT 
OrderMonth ,
totalSales ,
SUM(totalSales) OVER (ORDER BY OrderMonth ) AS RunningTotal 
FROM CTE_MONTHLY_SUMMARY

--------------------------------------------------
--SELECT*
--FROM V_MONTHLY_SUMMARY

--DROP VIEW V_MONTHLY_SUMMARY

----------------------------------------------
--provide a view that combines details from 
-- orders , products , customers and employees

/*CREATE VIEW V_ORDER_DETAILS AS (
SELECT
o.OrderID ,
o.OrderDate ,
p.Product ,
p.Category ,
CONCAT(COALESCE(c.FirstName,'') ,' ' ,COALESCE(c.LastName,'')) AS CustomerName ,
c.Country AS CustomerCountry,
CONCAT(COALESCE(e.FirstName,'') ,' ' ,COALESCE(e.LastName,'')) AS SalesName ,
e.Department ,
o.Sales ,
o.Quantity 
FROM Sales.Orders o
LEFT JOIN Sales.Products p
ON P.ProductID=O.ProductID
LEFT JOIN Sales.Customers c
ON c.CustomerID = o.CustomerID
LEFT JOIN Sales.Employees e
ON e.EmployeeID = o.SalesPersonID
) */