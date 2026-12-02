--scalar subquery
SELECT
AVG(Sales)
FROM Sales.Orders

--row subquery 
SELECT
CustomerID
FROM Sales.Orders

--table subquery
SELECT
*
FROM Sales.Orders

--FROM subquery

--find the products that have a price higher than the 
-- avg price of all products 

SELECT
*
FROM(
--subquery
	SELECT
	ProductID ,
	Price ,
	AVG(Price) OVER( ) AvgPrice 
	FROM Sales.Products )t
WHERE AvgPrice <Price 

--rank customers based on their total amunt of sales 

SELECT
* ,
ROW_NUMBER() OVER(ORDER BY TotalSales DESC)
FROM (
	SELECT
	CustomerID ,
	SUM(Sales)  TotalSales
	FROM Sales.Orders
	GROUP BY CustomerID
) T

--SELECT SUBQUERY 

--Show the product ids , names , prices , and total no. orders 
--MAIN QUERY
SELECT
ProductID ,
Product ,
Price ,
--SUBQUERY
(SELECT COUNT(*)  FROM Sales.Orders ) AS totalOrders
FROM Sales.Products ;


--JOIN SUBQUREY

--Show all customer details and find the total orders for each customer 

--main query 
SELECT
C.* ,
o.TotalOrder
from Sales.Customers C
LEFT JOIN (
--subquery
		SELECT 
		CustomerID ,
		COUNT(*) TotalOrder 
		FROM Sales.Orders
		GROUP BY CustomerID ) o
ON C.CustomerID = o.CustomerID

--WHERE SUBQUERY (comparison opr)

--find the products that have a price higher than the avg price of all products 

SELECT
ProductID ,
Product ,
Price FROM Sales.Products
WHERE  Price > (
--subquery
SELECT
AVG(Price) 
FROM Sales.Products)


--WHERE SUBQUERY(IN OPR)

--show the details of orders made by customers in germany 
SELECT
*
FROM Sales.Orders 
WHERE CustomerID IN (SELECT
CustomerID
FROM Sales.Customers
WHERE Country = 'Germany')

--show the details of orders made by customers in germany 
SELECT
*
FROM Sales.Orders 
WHERE CustomerID  NOT IN (SELECT
CustomerID
FROM Sales.Customers
WHERE Country = 'Germany')

--WHERE SUBQUERY(ANY OPR)

--find female employees whose salaries are
--greater than the salaries of any male employees


SELECT 
EmployeeID,
Gender ,
Salary
FROM Sales.Employees
WHERE Gender = 'F'
AND Salary > ANY  (SELECT 
Salary
FROM Sales.Employees
WHERE Gender = 'M')

--WHERE SUBQUERY(ALL OPR)

--find female employees whose salaries are
--greater than the salaries of aLL male employees

SELECT 
EmployeeID,
Gender ,
Salary
FROM Sales.Employees
WHERE Gender = 'F'
AND Salary > ALL (SELECT 
Salary
FROM Sales.Employees
WHERE Gender = 'M')


--CORRELATED SUBQUERY 

SELECT 
*,
(SELECT COUNT(*) FROM Sales.Orders o WHERE o.CustomerID = c.CustomerID) TotalSales
FROM Sales.Customers c

--EXISTS SUBQUERY 

--SHOW THE DETAILS OF ORDERS MADE BY CUSTOMERS IN GERMANY

SELECT
*
FROM Sales.Orders o
WHERE EXISTS (
SELECT 1
FROM Sales.Customers c
WHERE Country= 'Germany'
AND o.CustomerID = c.CustomerID 
)

--SHOW THE DETAILS OF ORDERS MADE BY CUSTOMERS not  IN GERMANY

SELECT
*
FROM Sales.Orders o
WHERE  NOT EXISTS (
SELECT 1
FROM Sales.Customers c
WHERE Country= 'Germany'
AND o.CustomerID = c.CustomerID 
)