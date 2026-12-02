--CTAS 

SELECT
DATENAME(MONTH , OrderDate) OrderMonth ,
COUNT(OrderID) TotalOrders
INTO Sales.MonthyOrders
FROM Sales.Orders 
GROUP BY DATENAME(MONTH , OrderDate)


SELECT*FROM Sales.MonthyOrders

--DROP TABLE Sales.MonthyOrders