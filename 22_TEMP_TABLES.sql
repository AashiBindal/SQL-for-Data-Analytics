--temp table 

--CREATION 
SELECT 
*
INTO #Orders
FROM Sales.Orders
-------------------------
SELECT*
FROM #Orders
-------------------------
DELETE FROM #Orders
WHERE OrderStatus = 'Delivered'
SELECT*
FROM #Orders
--------------------------
--store permanently
SELECT
*
INTO Sales.OrdersTest
FROM #Orders