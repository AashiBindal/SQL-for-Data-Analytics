/* Task: Using SalesDB, retrieve a list of all orders, along with the related customer, product, and employee details. For each order, display:

Order ID, Customer's Name, Product Name, Sales, Price, Sales Person's Name.*/

USE SalesDB

SELECT *
FROM sales.Orders ;

SELECT* FROM Sales.Employees;
SELECT* FROM Sales.OrdersArchive;
SELECT* FROM Sales.Customers;
SELECT*FROM Sales.Products ;

SELECT 
o.OrderID,
o.Sales ,
c.FirstName AS CustomerFirstName ,
c.LastName AS CustomerLastName ,
p.Product AS productName ,
p.Price ,
e.FirstName AS EmployeeFirstName ,
e.LastName AS EmployeeLastName 
FROM  Sales.Orders AS o
LEFT JOIN Sales.Customers AS c
ON o.CustomerID = c.CustomerID 
LEFT JOIN  Sales.Products AS p
ON o.ProductID = p.ProductID
LEFT JOIN Sales.Employees AS e 
ON o.SalesPersonID = e.EmployeeID