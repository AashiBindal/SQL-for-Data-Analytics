--sets operator 
SELECT 
FirstName ,
LastName 
FROM Sales.Customers
UNION 
SELECT 
FirstName ,
LastName 
FROM Sales.Employees
--------------------
SELECT 
CustomerID AS ID  ,
LastName 
FROM Sales.Customers
UNION 
SELECT 
EmployeeID  ,
LastName 
FROM Sales.Employees
-----------------
--make inccorect result 

SELECT 
LastName ,
 FirstName 
FROM Sales.Customers 
UNION 
SELECT 
FirstName ,
LastName 
FROM Sales.Employees 
--sql dont know about data they just match data type 
---------------------
--combine the data from employees ND CUSTOMERS INTO ONE TABLE 

SELECT 
CustomerID ,
FirstName ,
LastName
FROM Sales.Customers 
UNION 
SELECT 
EmployeeID ,
FirstName ,
LastName
FROM Sales.Employees
------------------------
--UNION ALL 
SELECT 
CustomerID ,
FirstName ,
LastName
FROM Sales.Customers 
UNION ALL 
SELECT 
EmployeeID ,
FirstName ,
LastName
FROM Sales.Employees
---------------------
--except (minus)
SELECT 
EmployeeID ,
FirstName ,
LastName
FROM Sales.Employees
EXCEPT 
SELECT 
CustomerID ,
FirstName ,
LastName
FROM Sales.Customers 
----------------------
--INTERSECT
SELECT 
CustomerID ,
FirstName ,
LastName
FROM Sales.Customers 
INTERSECT 
SELECT 
EmployeeID ,
FirstName ,
LastName
FROM Sales.Employees

--ORDERS ARE STORED IN SEPARATE TABLES (ORDERS AND ORDERSARCHIVE )
--COMBINE ALL ORDERS INTO ONE REPORT WITHOUT DUPLICATES 

SELECT 
'Orders' AS SourceTable 
,[OrderID]
,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
FROM 
Sales.Orders
	UNION
SELECT 
'OrdersArchive' AS SourceTable
 ,[OrderID]
      ,[ProductID]
      ,[CustomerID]
      ,[SalesPersonID]
      ,[OrderDate]
      ,[ShipDate]
      ,[OrderStatus]
      ,[ShipAddress]
      ,[BillAddress]
      ,[Quantity]
      ,[Sales]
      ,[CreationTime]
FROM 
Sales.OrdersArchive
ORDER BY OrderID ASC


























































