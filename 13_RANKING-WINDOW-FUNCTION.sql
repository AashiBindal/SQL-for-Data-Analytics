--RANKING WINDOW FUNCTION 

--INTEGER BASED RANKING 

--RANK THE ORDERS BASED ON THEIR SALES FROM HIGHEST TO LOWEST 
SELECT
OrderID ,
ProductID ,
Sales ,
ROW_NUMBER() OVER(ORDER BY Sales DESC) SalwsRank_row ,
RANK()       OVER(ORDER BY Sales DESC) SalesRank_rank ,
DENSE_RANK() OVER(ORDER BY Sales DESC) SalesRank_DENSE 
FROM Sales.Orders 

--USE CASE OF ROW_NUMBER 

--find the top highest sales for each product 
SELECT 
*
FROM (SELECT 
OrderID ,
ProductID,
Sales ,
ROW_NUMBER () OVER (PARTITION BY ProductID ORDER BY Sales DESC) RankByProduct
FROM Sales.Orders )t 
WHERE  RankByProduct = 1;

--find the lowest 2 customers based on thier total sales 
SELECT
*
FROM(
SELECT 
CustomerID,
SUM(Sales) TotalSales ,
ROW_NUMBER() OVER(ORDER BY SUM(Sales) ASC) RankBYCustomer
FROM Sales.Orders
GROUP BY CustomerID 
)T
WHERE RankBYCustomer <=2

--ASSIGN UNIQUE IDs TO THE ROWS OF THE 'ORDER ARCHIVE' TABLE 
SELECT 
OrderID ,
ProductID ,
ROW_NUMBER() OVER(ORDER BY OrderID ASC) assignUniqeNumber
FROM Sales.OrdersArchive
--or
SELECT 
ROW_NUMBER() OVER(ORDER BY OrderID , OrderDate ) uniqueID ,
*
FROM Sales.OrdersArchive

-- identity duplicates rows in the table 'order archive' and return a clean result without any duplicates
SELECT * FROM (
SELECT 
ROW_NUMBER() OVER(PARTITION BY OrderID ORDER BY CreationTime DESC ) rn,
*
FROM Sales.OrdersArchive )T 
WHERE rn = 1 ;
-------------------------------------------
--NTILE() FUNNCTION 

SELECT 
OrderID ,
Sales ,
NTILE(1) OVER(ORDER BY Sales DESC ) OneBucket ,
NTILE(2) OVER(ORDER BY Sales DESC ) TwoBucket ,
NTILE(3) OVER(ORDER BY Sales DESC ) ThreeBucket ,
NTILE(4) OVER(ORDER BY Sales DESC ) FourBucket
FROM Sales.Orders

--segment all orders into 3 categories :
-- high medium low 
SELECT
* ,
CASE WHEN Buckets = 1 THEN 'HIGH' 
     WHEN Buckets = 2 THEN 'MEDIUM'
     WHEN Buckets = 3 THEN 'LOW'
END SalesSegmentations
FROM (
SELECT 
   OrderID ,
   Sales ,
   NTILE(3) OVER(ORDER BY Sales DESC ) Buckets
FROM Sales.Orders 
)t

--IN ORDER TO EXPORT THE DATA , DIVIDE THE ORDERS INTO 2 GROUPS 

SELECT 
NTILE(2) OVER(ORDER BY OrderID ) BUCKETS  ,
*
FROM Sales.Orders
---------------------------------------------------------------------

--PERCENTAGE BASED RANKING 

--FIND THE PRODUCTS THAT FALL WITHIN THE HIGHEST 40% OF PRICE

SELECT 
* ,
CONCAT(DISTrank*100 , '%') Distrankper
FROM (
SELECT 
     Product ,
     Price   ,
     CUME_DIST() OVER(ORDER BY Price DESC) DISTrank
     FROM Sales.Products
     )T
     WHERE DISTrank <=0.4


     SELECT 
* ,
CONCAT(DISTrank*100 , '%') Distrankper
FROM (
SELECT 
     Product ,
     Price   ,
     PERCENT_RANK() OVER(ORDER BY Price DESC) DISTrank
     FROM Sales.Products
     )T
     WHERE DISTrank <=0.4












