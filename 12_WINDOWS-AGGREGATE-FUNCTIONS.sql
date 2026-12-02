--AGGREGATE WINDOW FUNCTIONS 

--COUNT() FUNCTION 
--FIND THE TOTAL NO. OF ORDERS 
SELECT
COUNT(*) AS TotalOrders
FROM Sales.Orders
--FIND THE NO. OF ORDERS 
--provide details such order_id & orderdate
SELECT
OrderID ,
FORMAT(OrderDate , 'MM-yyyy' ) AS OrderDate ,
COUNT(*) OVER(PARTITION BY FORMAT(OrderDate , 'MM-yyyy' )) AS TotalOrders
FROM Sales.Orders
--FIND THE NO. OF ORDERS 
--provide details such order_id & orderdate
--find total number of orders for each customers 
SELECT
OrderID ,
COUNT(*) OVER() TOTALLL ,
FORMAT(OrderDate , 'MM-yyyy' ) AS OrderDate ,
COUNT(*) OVER(PARTITION BY FORMAT(OrderDate , 'MM-yyyy' )) AS TotalOrders ,
CustomerID ,
COUNT(*) OVER(PARTITION BY CustomerID ) as OrderByCustomer
FROM Sales.Orders
--FIND THE NO. of  CUSTOMERS 
--add. provide all customers details 
SELECT 
*, 
COUNT(*) OVER() AS TotalCustomer
FROM Sales.Customers
--FIND THE TOTAL NO. OF SCORES FOR THE CUSTOMERS 
SELECT 
*, 
COUNT(Score) OVER() AS TotalCustomer ,
COUNT(Country) OVER() totalCountries 
FROM Sales.Customers
--check wheather the table 'orders' contain any duplicate rows
SELECT 
OrderID ,
COUNT(*) OVER(PARTITION BY OrderID) Checkpk
FROM Sales.Orders
--check wheather the table 'ordersArchive' contain any duplicate rows
SELECT
*
FROM(SELECT 
OrderID ,
COUNT(*) OVER(PARTITION BY OrderID) Checkpk
FROM Sales.OrdersArchive
)t WHERE Checkpk > 1
-----------------------------------------------------------------------

--SUM() FUNCTION
--FIND THE TOTAL SALES ACROSS ALL ORDERS 
--FIND THE TOTAL SALES FOR EACH PRODUCT 
--add. provide details such as orderId and order date 
SELECT
OrderID ,
OrderDate ,
ProductID ,
Sales ,
SUM(Sales) OVER() TotalSales ,
SUM(Sales) OVER(PARTITION BY ProductID ) SalesByProduct 
FROM Sales.Orders

--FIND THE PERCENTAGE CONTRIBUTION OF EACH PRODUCTS SALES TO THE TOTAL SALES 
SELECT 
OrderID ,
ProductID ,
Sales ,
SUM(Sales) OVER() TotalSales ,
ROUND(CAST(Sales AS Float ) / SUM(Sales) OVER () * 100 , 2 ) PercentageOfTotal 
FROM Sales.Orders
-----------------------------------------------------------
--AVG() FUNCTION 

--FIND THE AVERAGE SALES ACROSS ALL ORDERS 
--AND FIND THE AVERAGE SALES FOR EACH PRODUCT 
--ADD. PROVIDE DETAILS SUCH ORDERID , ORDER DATE 

SELECT
OrderID ,
OrderDate ,
Sales ,
AVG(Sales)  OVER()  AVGsALES  ,
AVG(Sales) OVER(PARTITION BY ProductID  ) AS AvgSalesByProduct 
FROM Sales.Orders

--find the avg scores of customers 
--details customerID lastname
SELECT
CustomerID ,
LastName ,
Score ,
AVG(COALESCE(Score , 0 ) ) OVER() AVGSCORE
FROM Sales.Customers

--FIND ALL ORDERS WHERE SALES ARE HIGHER THAN THE AVERAGE SALES ACROSS ALL ORDERS 
SELECT
*
FROM(SELECT
OrderID ,
ProductID ,
Sales,
AVG(Sales) OVER() avgSales
FROM Sales.Orders )T WHERE Sales >avgSales
-------------------------------------------
--MAX() MIN() FUNCTION 
/* FIND THE HIGHEST AND LOWEST SALES OF ALL ORDERS 
FIND the highest and lowest sales for each product 
add provide details such order id , order date */

SELECT 
     OrderID , 
     OrderDate ,
     ProductID ,
     Sales ,
     MAX(Sales) OVER() HighestSales ,
     MIN(Sales) OVER() LowestSales ,
     MAX(Sales) OVER(PARTITION BY ProductID ) HighestSalesBYProduct ,
     MIN(Sales) OVER(PARTITION BY ProductID) LowestSalesbyProduct
     FROM Sales.Orders

     --SHOW THE EMPLOYEES WHO HAAVE THE HIGHEST SALARIES 

    SELECT 
    *
    FROM ( SELECT
     *,
     MAX(Salary) OVER() HighestSalary
     FROM Sales.Employees )t 
     WHERE Salary = HighestSalary

     --CAL THE DEVIATION OF EACH SALE FROM BOTH 
     --MIN AND MAX SALES AMOUNT

     SELECT 
     OrderID , 
     OrderDate ,
     ProductID ,
     Sales ,
     MAX(Sales) OVER() HighestSales ,
     MIN(Sales) OVER() LowestSales ,
     Sales -   MIN(Sales) OVER() DeviationFromMin, 
      MAX(Sales) OVER() - Sales  DeviationFromMax
     FROM Sales.Orders
     ------------------------------------------------
     --cal the moving average of sales for each product over time
     SELECT
     OrderID ,
     ProductID ,
     OrderDate ,
     Sales ,
     AVG(Sales) OVER (PARTITION BY ProductID ) AvgByProduct ,
          AVG(Sales) OVER (PARTITION BY ProductID ORDER BY OrderDate ) AvgByProduct
     FROM Sales.Orders

     --cal the moving average of sales for each product over time , including only the next order 
         --cal the moving average of sales for each product over time
     SELECT
     OrderID ,
     ProductID ,
     OrderDate ,
     Sales ,
     AVG(Sales) OVER (PARTITION BY ProductID ) AvgByProduct ,
          AVG(Sales) OVER (PARTITION BY ProductID ORDER BY OrderDate  ROWS BETWEEN CURRENT ROW AND 1 FOLLOWING  ) RollingAvg
     FROM Sales.Orders







