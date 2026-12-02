--DATE AND TIME FUNCTIONS 
SELECT 
'2026-7-8' AS hardcode,
--GETDATE FUNCTION 
GETDATE()  TODAY ,
OrderID,
OrderDate ,
ShipDate ,
CreationTime 
FROM Sales.Orders
------------------------
--PART EXTRACTION 
--DAY , MONTH , YEAR FUNCTION 
SELECT
CreationTime ,
YEAR(CreationTime) YEAR ,
MONTH(CreationTime)  MONTH ,
DAY(CreationTime) DAY 
FROM Sales.Orders
-----------------------------
--DATEPART FUNCTION
SELECT 
DATEPART( YEAR ,CreationTime)  YEAR ,
DATEPART( mm ,CreationTime) MONTH ,
DATEPART( DAY ,CreationTime)  DAY ,
DATEPART( WEEKDAY ,CreationTime)  WEEKDAY ,
DATEPART( WEEK ,CreationTime)  WEEK ,
DATEPART( QUARTER ,CreationTime)  QUARTER ,
DATEPART( hour ,CreationTime)  HOUR ,
DATEPART( MINUTE ,CreationTime)  MIN ,
DATEPART( SECOND ,CreationTime)  SECOND 

FROM Sales.Orders
------------------------------------
--DATENAME FUNCTION 

SELECT 
CreationTime ,
DATEPART( MONTH ,CreationTime ) MONTH ,
DATENAME( MONTH ,CreationTime)  MONTH_NAME , --STRING
DATENAME( year  ,CreationTime)  year_NAME , --INT 
DATEPART( year ,CreationTime)  year  ,
DATENAME( WEEKDAY ,CreationTime)  WEEK_DAY_name
FROM Sales.Orders
------------------------------------------------
--DATETRUNC FUNCTION 
SELECT 
DATETRUNC(HOUR , CreationTime  )  HOUR , 
DATETRUNC(MINUTE , CreationTime  ) MIN ,
DATETRUNC(YEAR  , CreationTime  ) YEAR  ,
DATETRUNC(MONTH  , CreationTime  ) MONTH
FROM Sales.Orders
--USE TO AGGREGATE FUNCTION 
SELECT 
DATETRUNC(MONTH , CreationTime ) CREATION ,
COUNT (*) 
FROM Sales.Orders
GROUP BY DATETRUNC(MONTH , CreationTime ) 

SELECT 
DATETRUNC(YEAR , CreationTime ) CREATION ,
COUNT (*) 
FROM Sales.Orders
GROUP BY DATETRUNC(YEAR , CreationTime ) 
----------------------------------------
--EOMONTH FUNCTION 
SELECT
EOMONTH(CreationTime)  endofmonth ,
DATETRUNC( month , CreationTime )  startofthemonth,
CAST(DATETRUNC( month , CreationTime ) AS DATE )   startofthemonth
FROM Sales.Orders 
-----------------------
--use case of part extraction -data aggregation 
--how many orders were placed each year ??
SELECT
DATEPART(YEAR ,OrderDate),
COUNT(*) NO_OF_ORDERS
FROM Sales.Orders
GROUP BY DATEPART(YEAR ,OrderDate)

--HOW MANY ORDERS WEERE PLACED EACH MONTHS 
SELECT
--DATEPART(MONTH ,OrderDate),
DATENAME(MONTH ,OrderDate),
COUNT(*) NO_OF_ORDERS
FROM Sales.Orders
GROUP BY DATENAME(MONTH ,OrderDate)

--USE CASE OF PART EXTRACTION 
--DATA FILTERING

--Show all orders that were placed during the month of feb 
SELECT
*
FROM Sales.Orders 
WHERE MONTH(OrderDate) = 2


---------------------------------------------------------
------------------------------------------------------
--DATA FORMAT 
--FORMAT()
SELECT  
OrderID ,
CreationTime ,
FORMAT(CreationTime ,' MM-dd-yyyy ') USA_format,
FORMAT(CreationTime ,' dd-MM-yy ')  european_standard,
FORMAT(CreationTime ,' dd ')  dd,
FORMAT(CreationTime ,' ddd ') ddd ,
FORMAT(CreationTime ,' dddd ') full_nameOfday ,
FORMAT(CreationTime ,' MMM ') MMM ,
FORMAT(CreationTime ,' MMMM ') fullNameOfMonth
FROM Sales.Orders

--show creationtime using the format 
-- DAY WED Jan Q1 2025 12:34:56 pm
SELECT 
OrderID ,
CreationTime ,
'DAY '+ FORMAT(CreationTime ,' ddd MMM ') +
' Q' +DATENAME(quarter , CreationTime) + FORMAT(CreationTime , ' yyyy hh:mm:ss tt') AS CustomeFormate
FROM Sales.Orders

--use case -> data aggregation
SELECT 
FORMAT(OrderDate , 'MMM yy' ) orderdate,
COUNT(*)
FROM Sales.Orders
GROUP BY FORMAT(OrderDate , 'MMM yy' ) 
-- -> data standarization
----------------------------------------

--CONVERT()

SELECT
CONVERT(INT , '123') AS [STRING TO INT CONVERT],
CONVERT(DATE ,'2025-08-20' ) AS [STRING TO DATE],
CreationTime ,
CONVERT(DATE , CreationTime) as [datetime to date convert],
CONVERT(VARCHAR , CreationTime , 32 ) AS [USA std. style : 32 ]
FROM Sales.Orders

---------------------------------------

--CAST()

SELECT
CAST('123' AS INT) AS [STRING TO INT ],
CAST(123 AS VARCHAR ) AS [INT TO STRING ],
CAST('2025-08-20' AS DATE ) AS [STRING TO DATE],
CAST('2025-08-20' AS DATETIME2 ) AS [STRING TO DATETIME2 ],
CAST(CreationTime AS DATE) AS [Datetime to date]
FROM Sales.Orders

------------------------------------------------
-------------------------------------------------

--DATA CALCULATIONS

--DATEADD FUNCTION
SELECT 
OrderID,
OrderDate,
DATEADD(MONTH ,3 ,OrderDate) AS [add 3 months],
DATEADD(YEAR , -2 , OrderDate) AS [sub 2 years],
DATEADD(DAY , 8 , OrderDate) AS [add 8 days]
FROM Sales.Orders

--DATEDIFF()
SELECT
OrderDate,
ShipDate,
DATEDIFF(DAY , OrderDate , ShipDate ) 
FROM Sales.Orders
-- cal the age of the employee
SELECT
EmployeeID ,
BirthDate ,
DATEDIFF(year , BirthDate , GETDATE() ) AS AGE 
FROM Sales.Employees

-- FIND THE AVG SHIPPING DURATION IN DAYS FOR EACH MONTH 
SELECT 
OrderID ,
OrderDate ,
ShipDate ,
DATEDIFF(DAY , OrderDate , ShipDate) AS AVGSHIP
  FROM Sales.Orders

SELECT 
MONTH(OrderDate) AS OrderDate ,
AVG(DATEDIFF(DAY , OrderDate , ShipDate )) AvgShip 
FROM Sales.Orders
GROUP BY MONTH(OrderDate)

--find the number of days between each order and previous order 

--LAG() -> Access a value from the previous row 
SELECT 
OrderID ,
OrderDate AS CurrentOrderDate ,
LAG(OrderDate) OVER(ORDER BY OrderDate ) PreviousOrderdate ,
DATEDIFF(day , LAG(OrderDate) OVER(ORDER BY OrderDate ),OrderDate ) AS noOfDays
FROM Sales.Orders

-----------------------------------------------
-----------------------------------------------

-- DATE VALIDATION 
--ISDATE() 

SELECT ISDATE('123') DATECHECK1 ,
       ISDATE('2025') DATECHECK2 ,
       ISDATE('2025-08-20') DATECHECK3,
       ISDATE('20-08-2026') DATECHECK4


       --SUBQUERY 
SELECT 
OrderDATE ,
ISDATE(OrderDate),
CASE WHEN ISDATE(OrderDate) = 1 
     THEN CAST (OrderDate AS DATE ) 
     ELSE '9999-01-01'
END NewOrderDate 
FROM 
   (
   SELECT '2025-08-20' AS OrderDate  UNION 
    SELECT '2025-08-23' UNION 
    SELECT '2025-08' 
    )t







