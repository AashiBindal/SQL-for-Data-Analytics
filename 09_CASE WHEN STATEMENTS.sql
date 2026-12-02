/* Generate a report showing the total sales for each category:

High: If the total sales are higher than 50
Medium: If the total sales are between 20 and 50
Low: If the total sales are equal to or lower than 20

Sort the result from lowest to highest total sales.  */

SELECT
Category ,
SUM(Sales) AS totalSales
FROM (
SELECT
	OrderID ,
	Sales ,
CASE 
    WHEN Sales>50 THEN 'high'
	 WHEN Sales>20 THEN 'medium'
	  ELSE 'LOW'
END Category 
FROM Sales.Orders 
)T
GROUP BY Category
ORDER BY totalSales DESC

--RETRIEVE EMPLOYEE DETAILS WITH GENDER DISPLAYED AS FULL TEXT 
SELECT 
EmployeeID ,
FirstName ,
LastName ,
Gender ,
CASE
    WHEN Gender = 'F' THEN 'FEMALE'
	WHEN Gender = 'M' THEn 'MALE'
	ELSE 'NOT AVAIALBE'
END  GenderFullText 
FROM Sales.Employees

--retrieve customer details with abbreviated country code 

SELECT 
CustomerID ,
FirstName ,
LastName ,
Country ,
CASE 
   WHEN Country = 'Germany' THEN 'DE'
   WHEN Country = 'USA' THEN 'US'
   ELSE 'n/a'
END CountryAbbr
FROM Sales.Customers
--quick form
SELECT 
CustomerID ,
FirstName ,
LastName ,
Country ,
CASE Country 
   WHEN  'Germany' THEN 'DE'
   WHEN  'USA' THEN 'US'
   ELSE 'n/a'
END CountryAbbr
FROM Sales.Customers

--find the avg scores of customers and treat nulls as 0
--additionally provide details such customeid and lastname 

SELECT 
    CustomerID,
    LastName,
    Score,

    CASE 
        WHEN Score IS NULL THEN 0
        ELSE Score
    END AS ScoreClean,

    AVG(
        CASE 
            WHEN Score IS NULL THEN 0
            ELSE Score
        END
    ) OVER() AS AvgCustomerClean,

    AVG(Score) OVER() AS AvgCustomer

FROM Sales.Customers;

--count how many times each customer has made an order with sales greater than 30 
SELECT 
CustomerID ,
 SUM (CASE 
    WHEN Sales > 30 then 1 
    ELSE 0 
END  ) TotalOrders ,
COUNT(*) TOTALORDERS 
FROM Sales.Orders 
GROUP BY CustomerID