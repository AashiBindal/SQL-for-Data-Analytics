--CTE (COMMON TABLE EXPRESSSION) 

--Standalone cte 

--step1 find the total sales per customer
WITH CTE_TOTAL_SALES AS (
        SELECT
        CustomerID ,
        SUM(Sales) AS totalSales
        FROM Sales.Orders
        GROUP BY CustomerID 
        )
--step 2 find the last order date for each customer 
,CTE_last_order AS (
SELECT 
CustomerID ,
MAX(OrderDate)  AS last_orderDate 
FROM Sales.Orders
GROUP BY CustomerID 
) 
 -- STEP 3 rank customers based on total sales per customer 
,CTE_Customer_RANK AS(
SELECT 
CustomerID ,
totalSales ,
RANK() OVER(ORDER BY totalSales DESC ) AS CustomerRank
FROM CTE_TOTAL_SALES )
--STEP 4 segment customers based on their total sales 
, CTE_Customer_segment AS (
SELECT 
CustomerID ,
totalSales ,
CASE WHEN totalSales > 100 THEN 'high'
     WHEN totalSales > 50  THEN 'medium'
     ELSE 'low'
END CustomerSegments 
FROM CTE_TOTAL_SALES

)
--main query 
SELECT 
c.CustomerID ,
c.FirstName ,
c.LastName ,
cts.totalSales,
clo.last_orderDate ,
ccr.CustomerRank ,
ccs.CustomerSegments 
FROM Sales.Customers c
LEFT JOIN CTE_TOTAL_SALES cts
ON cts.CustomerID = c.CustomerID
LEFT JOIN CTE_last_order clo
ON clo.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_RANK ccr 
ON ccr.CustomerID = c.CustomerID
LEFT JOIN CTE_Customer_segment  ccs
ON ccs.CustomerID = c.CustomerID



--dont use more than 5 ctes in one queery ; otherwise 
-- your code eill be hard to understand and maintain
----------------------------------------------------------------------------------------------------
--recursive cte
----genrate a sequence of no. from 1 to 20.

--anchor query
WITH SERIES AS(
SELECT
1 AS MyNumber 

UNION ALL
--RECURSIVE QUERY 
SELECT 
MyNumber + 1 
FROM SERIES 
WHERE MyNumber <1000 )
--MAIN QUERY
SELECT 
MyNumber 
FROM 
SERIES
OPTION (MAXRECURSION 5000)

--SHOW THE EMPLOYEE HIERARCHY BY DISPLAYING EACH EMPLOYEE LEVEL WITHIN THE ORGANIZATION

--anchor query
WITH CTE_EMP_HIER AS (
SELECT 
EmployeeID ,
FirstName ,
ManagerID ,
1 AS level 
FROM Sales.Employees
WHERE ManagerID IS NULL 

UNION ALL 
--recursive query 
SELECT
e.EmployeeID ,
e.FirstName ,
e.ManagerID ,
level + 1 
FROM Sales.Employees AS e
INNER JOIN CTE_EMP_HIER ceh
ON e.ManagerID = ceh.EmployeeID
)
--main query 
SELECT *
FROM CTE_EMP_HIER 
