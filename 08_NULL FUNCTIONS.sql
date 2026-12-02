--NULL FUNCTIONS 

--ISNULL FUNCTION 
--COALESCE() FUNCTION

--find the avg score of the customers 
SELECT 
CustomerID ,
Score ,
COALESCE(Score , 0 ) AS Score2,
AVG(Score)  OVER ()  AvgScores ,
AVG( COALESCE (Score , 0 )) OVER() AvgScore2
FROM Sales.Customers

--display the full name of customers in a single field by merging their first and last names
-- and add 10 bonus points to each customers score 
SELECT
FirstName ,
LastName ,
CONCAT(FirstName ,' ', LastName ) AS fullName ,
Score ,
COALESCE(score , 0 )  + 10 AS  ScoreWithBonus
FROM Sales.Customers

--HANDLING NULLS BEFORE JOINING TABLE 
-- HANDLING NULLS BEFORE SORTING DATA

--SORT THE CUSTOMERS FROM LOWEST TO HIGHEST SCORES ,
--WITH NULLS APPEARING LAST 

SELECT 
Score 
FROM Sales.Customers
ORDER BY Score ASC
-- 1st method->replace the nulls with very big number 

SELECT 
Score ,
COALESCE(Score , 9999) AS Mthod1
FROM Sales.Customers
ORDER BY COALESCE(Score , 9999)   ASC 

--2nd method -> more professionalm

SELECT 
Score ,
CASE WHEN Score IS NULL THEN 1 ELSE 0 END FLAG 
FROM Sales.Customers
ORDER BY CASE WHEN Score IS NULL THEN 1 ELSE 0 END , Score ASC 

----------------------------------------------------------

--NULLIF() FUNCTION 

--FIND THE SALES PRiCE FOR EACH ORDER BY DIVIDING THE SALES BY THE QUANTITY

SELECT 
OrderID ,
Sales ,
Quantity ,
Sales / NULLIF(Quantity , 0) AS price 
FROM Sales.Orders

------------------------------------------------------
--IS NULL OR IS NOT NULL 

--IDENTIFY THE CUSTOMERS WHO HAVE NO SCORES
SELECT 
*
FROM Sales.Customers
WHERE Score IS NULL
--LIST ALL CUS WHO HAVE SCORES 
SELECT 
*
FROM Sales.Customers
WHERE Score IS  NOT NULL

--LIST ALL DETAILS FOR CUSTOMERS WHO HAVE NOT PLACED ANY ORDERS 

SELECT 
c.*,
o.OrderID 
FROM Sales.Customers c
LEFT JOIN  Sales.Orders o 
ON c.CustomerID = o.CustomerID 
WHERE o.CustomerID IS NULL

---------------------------------------------------
----------------------------------------------------
WITH Orders AS (
SELECT 1 ID , 'A' Category UNION 
SELECT 2 , NULL UNION 
SELECT 3 ,'' UNION 
SELECT 4 , '  '
)
SELECT 
* ,
DATALENGTH(Category)  AS CategoryLEN,
TRIM(Category) ,
DATALENGTH(TRIM(Category)) POLICY1 ,
NULLIF(TRIM(Category) , '')  POLICY2 ,
COALESCE(NULLIF(TRIM(Category) , '')  , 'unknowm' ) POLICY3
FROM Orders
