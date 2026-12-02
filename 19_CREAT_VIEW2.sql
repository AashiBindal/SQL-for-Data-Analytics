--provide a view that combines details from 
-- orders , products , customers and employees

/*CREATE VIEW Sales.V_ORDER_DETAILS AS (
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
)
*/


SELECT
*FROM Sales.V_ORDER_DETAILS_EU











