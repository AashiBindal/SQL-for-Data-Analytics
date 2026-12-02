--WINDOW FUNCTION 

--find the total sales across all orders 

SELECT 
SUM(Sales) TotalSales
FROM Sales.Orders

--find the total sales for each product 
SELECT 
ProductID ,
SUM(Sales) TotalSales
FROM Sales.Orders
GROUP BY ProductID

--find the total sales for each product 
--additionally provide details such order id and order date 
SELECT 
OrderID ,
OrderDate ,
ProductID ,
SUM(Sales) TotalSales
FROM Sales.Orders
GROUP BY OrderID ,
         OrderDate ,
         ProductID ---not working now use windows function 

--correct sol by use window function 
SELECT 
OrderID ,
OrderDate ,
ProductID ,
     SUM(Sales) OVER(PARTITION BY ProductID ORDER BY OrderID  ) [totalSales]
FROM Sales.Orders 
--ORDER BY OrderID 

--rank each order based on their sales 
--from highest to lowest 
--add. provide details such order id and orderdate

SELECT 
     OrderID,
     OrderDate ,
     Sales ,
RANK() OVER( ORDER BY Sales DESC )
FROM Sales.Orders

-------------------
SELECT 
     OrderID ,
     OrderDate ,
     OrderStatus ,
     Sales ,
     SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate 
     ROWS BETWEEN CURRENT ROW AND 2 FOLLOWING 
     ) [sales]
     FROM Sales.Orders
     ----------------------
-- SHORT CUT (ONLY FOR PRECEDING)
     SELECT 
     OrderID ,
     OrderDate ,
     OrderStatus ,
     Sales ,
     SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate 
     ROWS   2 PRECEDING 
     ) [sales]
     FROM Sales.Orders
     -----------------------
       SELECT 
     OrderID ,
     OrderDate ,
     OrderStatus ,
     Sales ,
     SUM(Sales) OVER(PARTITION BY OrderStatus ORDER BY OrderDate 
     ROWS   UNBOUNDED PRECEDING 
     ) [sales]
     FROM Sales.Orders;
     ------------------------

     --FIND THE TOTAL SALES FOR EACH ORDER STATUS ONLY FOR TWO PRODUCTS 101 AND 102 
         
 SELECT 
     OrderID ,
     OrderDate ,
     OrderStatus ,
     ProductID ,
     Sales ,
     SUM(Sales) OVER( PARTITION BY OrderStatus ) Totalsales
     FROM Sales.Orders
     WHERE ProductID IN (101,102)


     --rank customers based on thier total sales

     SELECT 
     CustomerID ,
     SUM(Sales) TotalSales ,
     RANK() OVER(ORDER BY  SUM(Sales) DESC  ) [RankCustomers]
   FROM  Sales.Orders 
   GROUP BY CustomerID
          

























