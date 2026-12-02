--VALUE WINDOW FUNCTION 

/*
analyze the month-over-month (mom) performance
by finding the percentage change in sales 
between the current and previous month
*/
SELECT
* ,
CurrentMonthSales -PREVIOUSmonthSales AS MOM_CHANGE ,
ROUND(CAST((CurrentMonthSales -PREVIOUSmonthSales) AS FLOAT )/PREVIOUSmonthSales*100 ,1) AS MOM_PER
FROM
(
SELECT 
MONTH(OrderDate) AS OrderMonth ,
SUM(Sales )  AS CurrentMonthSales ,
LAG(SUM(Sales )) OVER(ORDER BY MONTH(OrderDate) ) PREVIOUSmonthSales
FROM Sales.Orders
GROUP BY  MONTH(OrderDate)
)t

--IN ORDER TO ANALYZE CUSTOMER LOTALTY
--RANK CUSTOMERS BASED ON THE AVG DAYS BETWEEN THEIR ORDERS
SELECT 
CustomerID ,
AVG(DysUnitNextOrder)  avgdate ,
RANK() OVER(ORDER BY COALESCE(AVG(DysUnitNextOrder),9999))  RankAvg
FROM(
SELECT 
OrderID ,
CustomerID ,
OrderDate AS currentOrder ,
LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate ) NextOrder ,
DATEDIFF(DAY , OrderDate ,LEAD(OrderDate) OVER(PARTITION BY CustomerID ORDER BY OrderDate )) DysUnitNextOrder
FROM Sales.Orders
 )t 
GROUP BY CustomerID 


--FIND THE LOWEST AND HIGHEST SALES FOR EACH PRODUCT 
SELECT 
      OrderID ,
      ProductID ,
      Sales ,
      FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales)  lowesrSales ,
      LAST_VALUE(Sales ) OVER(PARTITION BY ProductID ORDER BY Sales ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING)  higestSales ,
      FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales DESC )  HIHESTSales2 ,
      MIN(Sales) OVER(PARTITION BY ProductID )  lowesrSales2 ,
      MAX(Sales ) OVER(PARTITION BY ProductID )  HIHESTSales3

FROM Sales.Orders


--FIND THE LOWEST AND HIGHEST SALES FOR EACH PRODUCT 
--FIND the diff in sales btw the current and lowest sales
SELECT 
      OrderID ,
      ProductID ,
      Sales ,
      FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales)  lowesrSales ,
      LAST_VALUE(Sales ) OVER(PARTITION BY ProductID ORDER BY Sales ROWS BETWEEN CURRENT ROW AND UNBOUNDED FOLLOWING)  higestSales ,
     Sales -  FIRST_VALUE(Sales) OVER(PARTITION BY ProductID ORDER BY Sales)  AS SalesDiff

FROM Sales.Orders










