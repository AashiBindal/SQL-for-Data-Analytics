CREATE VIEW Sales.V_MONTHLY_SUMMARY AS
(
SELECT 
DATETRUNC(MONTH , OrderDate) OrderMonth ,
SUM(Sales) totalSales ,
COUNT(OrderID) totalOrders ,
SUM(Quantity) TotalQuantity
FROM Sales.Orders
GROUP BY DATETRUNC(MONTH , OrderDate)
)
