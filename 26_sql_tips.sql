--TIP1 :  SELECT ONLY WHAT YOU NEED

--BAD PRACTICE 
SELECT * FROM Sales.Customers
--GOOD PRACTICE
SELECT CustomerID , FirstName FROM Sales.Customers
--------------------------------------------------

--TIP2 : Avoid unneccessary distonct and order by 

SELECT DISTINCT 
FirstName 
FROM Sales.Customers
ORDER BY FirstName
---------------------------------------------------

--TIP3 : for exploration purpose , limit rows ! 

--bad 
SELECT 
  OrderID ,
  Sales 
from Sales.Orders

--good
SELECT top 10 
  OrderID ,
  Sales 
from Sales.Orders
--------------------------------------------------

--TIP4 : CREATE NONCLUSTERED INDEX ON FREQUENTLY USED COL IN WHERE CLAUSE 

--bad 
SELECT * FROM Sales.Orders WHERE OrderStatus = 'Delivered'

--good
SELECT * FROM Sales.Orders WHERE OrderStatus = 'Delivered'
CREATE NONCLUSTERED INDEX Idx_Orders_OrderStatus ON Sales.Orders(OrderStatus)
-------------------------------------------------------------------------------

--TIP5 : Avoid applying functions to col in where clauses

--bad
SELECT*FROM Sales.Orders
WHERE LOWER(OrderStatus) = 'delivered'
--fun on col can block index usage

SELECT *
FROM Sales.Orders
WHERE YEAR(OrderDate) = 2025

--good
SELECT*FROM Sales.Orders
WHERE OrderStatus = 'Delivered'

SELECT *
FROM Sales.Orders
WHERE OrderDate BETWEEN '2025-01-01' AND '2025-12-31'

---------------------------------------------------------

--TIP6 : AVOID LEADING WILDCARDS AS THEY PREVENT INDEX USAGE

--BAD 
SELECT * FROM Sales.Customers WHERE LastName LIKE '%GOLD%'

--GOOD
SELECT * FROM Sales.Customers WHERE LastName LIKE 'GOLD%'
-------------------------------------------------------------

--TIP7 : USE IN INSTEAD OF MULTIPLE OR 

--bad
SELECT * FROM Sales.Orders
WHERE CustomerID = 1 or CustomerID=2 or CustomerID = 3

--good
SELECT *FROM Sales.Orders
WHERE CustomerID IN (1,2,3)
-------------------------------------------------------------

--TIP8 : Understand the speed fo joins and use inner join when possible

-- Best Performance
SELECT c.FirstName, o.OrderID
FROM Sales.Customers c
INNER JOIN Sales.Orders o
    ON c.CustomerID = o.CustomerID;


-- Slightly Slower Performance
SELECT c.FirstName, o.OrderID
FROM Sales.Customers c
RIGHT JOIN Sales.Orders o
    ON c.CustomerID = o.CustomerID;

SELECT c.FirstName, o.OrderID
FROM Sales.Customers c
LEFT JOIN Sales.Orders o
    ON c.CustomerID = o.CustomerID;


-- Worst Performance
SELECT c.FirstName, o.OrderID
FROM Sales.Customers c
FULL OUTER JOIN Sales.Orders o
    ON c.CustomerID = o.CustomerID;

    ---------------------------------------------------------------

    --TIP9 : USE explicit join (ANSI join) instead of implicit join (non ANSI join)

    --bad
    SELECT o.OrderID , c.FirstName 
    from Sales.Customers c , Sales.Orders o
    where c.CustomerID = o.CustomerID

    --good
      SELECT o.OrderID , c.FirstName 
    from Sales.Customers c 
   inner  join Sales.Orders o
  on c.CustomerID = o.CustomerID
  ----------------------------------------------------------

  --TIP11 : make sure to index the col used in the on clause


  SELECT c.FirstName , o.OrderID 
  FROM Sales.Orders o
  inner join Sales.Customers c
  on c.CustomerID = o.CustomerID

  create nonclustered index IX_Orders_CustomerID ON Sales.Orders (CustomerID)
  ---------------------------------------------------------------------------------

  --TIP12 : FILTER BEFORE JOINING (BIG TABLES)

  -- Filter After Join (WHERE)
SELECT c.FirstName, o.OrderID
FROM Sales.Customers c
INNER JOIN Sales.Orders o
    ON c.CustomerID = o.CustomerID
WHERE o.OrderStatus = 'Delivered';


-- Filter During Join (ON)
SELECT c.FirstName, o.OrderID
FROM Sales.Customers c
INNER JOIN Sales.Orders o
    ON c.CustomerID = o.CustomerID
    AND o.OrderStatus = 'Delivered';


-- Filter Before Join (SUBQUERY)
SELECT c.FirstName, o.OrderID
FROM Sales.Customers c
INNER JOIN (
    SELECT OrderID, CustomerID
    FROM Sales.Orders
    WHERE OrderStatus = 'Delivered'
) o
    ON c.CustomerID = o.CustomerID;

    --try to isolate the preparation step in a CTE or subquery 
-----------------------------------------------------------------

--TIP13 : Aggregate before joining (big table)

--best practice for small-medium tables
-- Grouping and Joining

SELECT 
    c.CustomerID,
    c.FirstName,
    COUNT(o.OrderID) AS OrderCount
FROM Sales.Customers c
INNER JOIN Sales.Orders o
    ON c.CustomerID = o.CustomerID
GROUP BY 
    c.CustomerID,
    c.FirstName;

--best practice for big tables
-- Pre-aggregated Subquery

SELECT 
    c.CustomerID,
    c.FirstName,
    o.OrderCount
FROM Sales.Customers c
INNER JOIN (
    SELECT 
        CustomerID,
        COUNT(OrderID) AS OrderCount
    FROM Sales.Orders
    GROUP BY CustomerID
) o
    ON c.CustomerID = o.CustomerID;

--bad practice : correlated queries are inefficient because sql execute aggregations for every row 
-- Correlated Subquery

SELECT
    c.CustomerID,
    c.FirstName,
    (
        SELECT COUNT(o.OrderID)
        FROM Sales.Orders o
        WHERE o.CustomerID = c.CustomerID
    ) AS OrderCount
FROM Sales.Customers c;

-----------------------------------------------------------------------
--TIP14 : USE UNION instead of OR in joins 

--bad practice 
SELECT 
o.OrderID , c.FirstName
FROM Sales.Customers c
INNER JOIN Sales.Orders o
ON c.CustomerID=o.CustomerID
or c.CustomerID = o.SalesPersonID

--good practice 
SELECT 
o.OrderID , c.FirstName
FROM Sales.Customers c
INNER JOIN Sales.Orders o
ON c.CustomerID=o.CustomerID
UNION
SELECT 
o.OrderID , c.FirstName
FROM Sales.Customers c
INNER JOIN Sales.Orders o
oN c.CustomerID = o.SalesPersonID
----------------------------------------------------------------------

--TIP15: check for nested loops and use SQL hints 

--bad practice 
SELECT o.orderID , c.FirstName
FROM Sales.Customers c 
inner join Sales.Orders o
ON c.CustomerID = o.CustomerID

--good practice 
SELECT o.orderID , c.FirstName
FROM Sales.Customers c 
inner join Sales.Orders o
ON c.CustomerID = o.CustomerID
option (HASH JOIN)
------------------------------------------------------------------------------------
--TIP16 : USE UNION ALL instead of using UNION | duplicates are acceptable

--BAD
SELECT CustomerID FROM Sales.Orders
UNION 
SELECT CustomerID FROM Sales.OrdersArchive

--GOOD 
SELECT CustomerID FROM Sales.Orders
UNION ALL
SELECT CustomerID FROM Sales.OrdersArchive
----------------------------------------------------------

--TIP17 : --TIP16 : USE UNION ALL+ DISTINCT  instead of using UNION | duplicates are  not acceptable

--bad practice 
SELECT CustomerID FROM Sales.Orders
UNION 
SELECT CustomerID FROM Sales.OrdersArchive

--GOOD 
SELECT DISTINCT CustomerID
FROM (
SELECT CustomerID FROM Sales.Orders
union all 
SELECT CustomerID FROM Sales.OrdersArchive
)combineData
--------------------------------------------------------------------------------------------------------------

--TIP18 : USE COLUMNSTORE INDEX FOR AGGREGATIONS ON LARGE TABLE 

SELECT CustomerID , COUNT(OrderID ) AS OrderCount
FROM Sales.Orders 
GROUP BY CustomerID 
--CREATE CLUSTERED COLUMNSTORE INDEX Idx_Orders_ColumnStore on Sales.Orders

--------------------------------------------------------------------------------.

--TIP19 : Pre-Aggregate data and store it in new Table for reporting 

SELECT MONTH(OrderDate) OrderYear , SUM(Sales) as TotalSales 
INTO Sales.SalesSummary
from Sales.Orders
group by MONTH(OrderDate)

SELECT OrderYear , TotalSales from Sales.SalesSummary

-----------------------------------------------------------------------------

--TIP20 : 


-- JOIN

SELECT o.OrderID, o.Sales
FROM Sales.Orders o
INNER JOIN Sales.Customers c
    ON o.CustomerID = c.CustomerID
WHERE c.Country = 'USA';


-- EXISTS

SELECT o.OrderID, o.Sales
FROM Sales.Orders o
WHERE EXISTS (
    SELECT 1
    FROM Sales.Customers c
    WHERE c.CustomerID = o.CustomerID
      AND c.Country = 'USA'
);


-- IN (bad practice)

SELECT o.OrderID, o.Sales
FROM Sales.Orders o
WHERE o.CustomerID IN (
    SELECT CustomerID
    FROM Sales.Customers
    WHERE Country = 'USA'
);

----------------------------------------------------------------------

--TIP21 : Avoid redundant logic in your query 

SELECT EmployeeID, FirstName, 'Above Average' Status
FROM Sales.Employees
WHERE Salary > (SELECT AVG(Salary) FROM Sales.Employees)

UNION ALL

SELECT EmployeeID, FirstName, 'Below Average' Status
FROM Sales.Employees 
WHERE Salary < (SELECT AVG(Salary) FROM Sales.Employees);

--good practice
--use case when 

--------------------------------------------------

--TIP22 : Avoid varchar and text if possible 

--TIP23 : Use the not null constraint where applicable

--TIP24 : ensure all your tables have a aclustered primary key

--TIP25 : Create non-clustered index for foreign keys that are used frequently 

CREATE TABLE CustomersInfo (
    CustomerID INT PRIMARY KEY CLUSTERED,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Country VARCHAR(50) NOT NULL,
    TotalPurchases FLOAT,
    Score INT,
    BirthDate DATE,
    EmployeeID INT,

    CONSTRAINT FK_CustomersInfo_EmployeeID
        FOREIGN KEY (EmployeeID)
        REFERENCES Sales.Employees(EmployeeID)
);


CREATE NONCLUSTERED INDEX IX_CustomersInfo_EmployeeID
ON CustomersInfo(EmployeeID);





















