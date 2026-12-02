--step1 : write a query 
--for US Customers find the total number of customers and the avgerage score 

SELECT
COUNT(*) TotalCustomers ,
AVG(Score) avgscore 
FROM Sales.Customers
WHERE Country = 'USA'

--Step2 : turning the query into a stored procedure

CREATE PROCEDURE GetCustomerSummary  AS
BEGIN
SELECT
COUNT(*) TotalCustomers ,
AVG(Score) avgscore 
FROM Sales.Customers
WHERE Country = 'USA'
END

--Step3 : execute the stored procedure 

EXEC GetCustomerSummary

--For german customers find the total number of customers and the avg score 
CREATE PROCEDURE GetCustomerSummaryGermany  AS
BEGIN
SELECT
COUNT(*) TotalCustomers ,
AVG(Score) avgscore 
FROM Sales.Customers
WHERE Country = 'Germany'
END

EXEC GetCustomerSummaryGermany

--parameters 

ALTER PROCEDURE GetCustomerSummary @Country Nvarchar (50)
AS
BEGIN
SELECT
COUNT(*) TotalCustomers ,
AVG(Score) avgscore 
FROM Sales.Customers
WHERE Country = @Country
END

--EXECUTE THE STORED PROCEDURE 

EXEC GetCustomerSummary @Country = 'Germany' --user input 

EXEC GetCustomerSummary @Country = 'USA' 

--DROP PROCEDURE GetCustomerSummaryGermany

--DEFAULT VALUE


ALTER PROCEDURE GetCustomerSummary @Country Nvarchar (50) = 'USA'
AS
BEGIN
SELECT
COUNT(*) TotalCustomers ,
AVG(Score) avgscore 
FROM Sales.Customers
WHERE Country = @Country ; 


--FIND THE TOTAL NO. OF ORDERS AND TOTAL SALES 

SELECT 
COUNT(OrderID) TotalOrders ,
SUM(Sales) TotalSales 
FROM Sales.Orders o
join Sales.Customers c
ON c.CustomerID = o.CustomerID
where c.Country =@Country 


END

--EXECUTE THE STORED PROCEDURE 

EXEC GetCustomerSummary @Country = 'Germany' --user input 

-------------------------------------------------------------------
--FIND THE TOTAL NO. OF ORDERS AND TOTAL SALES 

SELECT 
COUNT(OrderID) TotalOrders ,
SUM(Sales) TotalSales 
FROM Sales.Orders o
join Sales.Customers c
ON c.CustomerID = o.CustomerID
where c.Country = 'USA'
-----------------------------------------------------------
--VARIABLE 

ALTER PROCEDURE GetCustomerSummary @Country Nvarchar (50) = 'USA'
AS
BEGIN

DECLARE @TotalCustomer  INT , @AvgScore FLOAT ;


SELECT
 @TotalCustomer = COUNT(*)  ,
 @AvgScore = AVG(Score) 
FROM Sales.Customers
WHERE Country = @Country ; 

PRINT 'TOTAL Customers FROM '+ @Country + ':' + CAST( @TotalCustomer AS NVARCHAR )  ;
PRINT 'Avg score  FROM '+ @Country + ':' + CAST (  @AvgScore AS NVARCHAR ) ;

--FIND THE TOTAL NO. OF ORDERS AND TOTAL SALES 

SELECT 
COUNT(OrderID) TotalOrders ,
SUM(Sales) TotalSales 
FROM Sales.Orders o
join Sales.Customers c
ON c.CustomerID = o.CustomerID
where c.Country =@Country 


END

--EXECUTE THE STORED PROCEDURE 
EXEC GetCustomerSummary
EXEC GetCustomerSummary @Country = 'Germany' --user input 
------------------------------------------------------------------------------------------------------

--CONTROL STATEMENT 
--IF-ELSE 

ALTER PROCEDURE GetCustomerSummary @Country Nvarchar (50) = 'USA'
AS
BEGIN

DECLARE @TotalCustomer  INT , @AvgScore FLOAT ;
--PREPARE AND CLEANUP DATA 

IF EXISTS (SELECT 1 FROM Sales.Customers WHERE Score IS NULL AND Country = @Country)
BEGIN 
     PRINT ('UPDATING NULL SCORES TO 0')
     UPDATE Sales.Customers
     SET Score = 0
     WHERE Score IS NULL AND Country = @Country
END 

ELSE 
BEGIN
PRINT('NO NULL SCORES FOUND')
END ;

--Genrating reports 

SELECT
 @TotalCustomer = COUNT(*)  ,
 @AvgScore = AVG(Score) 
FROM Sales.Customers
WHERE Country = @Country ; 

PRINT 'TOTAL Customers FROM '+ @Country + ':' + CAST( @TotalCustomer AS NVARCHAR )  ;
PRINT 'Avg score  FROM '+ @Country + ':' + CAST (  @AvgScore AS NVARCHAR ) ;

--FIND THE TOTAL NO. OF ORDERS AND TOTAL SALES 

SELECT 
COUNT(OrderID) TotalOrders ,
SUM(Sales) TotalSales 
FROM Sales.Orders o
join Sales.Customers c
ON c.CustomerID = o.CustomerID
where c.Country =@Country 


END
GO

--EXECUTE THE STORED PROCEDURE 
EXEC GetCustomerSummary
EXEC GetCustomerSummary @Country = 'Germany' --user input 

------------------------------------------------------------------------

--ERROR HANDLING 

ALTER PROCEDURE GetCustomerSummary @Country Nvarchar (50) = 'USA'
AS
BEGIN
BEGIN TRY

DECLARE @TotalCustomer  INT , @AvgScore FLOAT ;
--PREPARE AND CLEANUP DATA 

IF EXISTS (SELECT 1 FROM Sales.Customers WHERE Score IS NULL AND Country = @Country)
BEGIN 
     PRINT ('UPDATING NULL SCORES TO 0')
     UPDATE Sales.Customers
     SET Score = 0
     WHERE Score IS NULL AND Country = @Country
END 

ELSE 
BEGIN
PRINT('NO NULL SCORES FOUND')
END ;

--Genrating reports 

SELECT
 @TotalCustomer = COUNT(*)  ,
 @AvgScore = AVG(Score) 
FROM Sales.Customers
WHERE Country = @Country ; 

PRINT 'TOTAL Customers FROM '+ @Country + ':' + CAST( @TotalCustomer AS NVARCHAR )  ;
PRINT 'Avg score  FROM '+ @Country + ':' + CAST (  @AvgScore AS NVARCHAR ) ;

--FIND THE TOTAL NO. OF ORDERS AND TOTAL SALES 

SELECT 
COUNT(OrderID) TotalOrders ,
SUM(Sales) TotalSales ,
1/0
FROM Sales.Orders o
join Sales.Customers c
ON c.CustomerID = o.CustomerID
where c.Country =@Country 

END TRY 

BEGIN CATCH
     PRINT('AN ERROR OCCURED.');
     PRINT('ERROR MESSAGE : ' + ERROR_MESSAGE());
     PRINT('ERROR NUMBER : ' +  CAST(ERROR_LINE() AS NVARCHAR )) ;
     PRINT('ERROR PROCEDURE  ' + ERROR_PROCEDURE()) ; 
END CATCH
END
GO

--EXECUTE THE STORED PROCEDURE 
EXEC GetCustomerSummary
EXEC GetCustomerSummary @Country = 'Germany' --user input 

----------------------------------------------------------------------------------
