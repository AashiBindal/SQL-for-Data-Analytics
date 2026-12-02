--STRING FUNCTIONS 

-- show a list of a customers first name together with their country in one col
--CONCAT FUNCTION 
SELECT 
first_name ,
country ,
CONCAT (first_name ,' ' , country ) AS name_country
FROM customers
--------------------------------------------
--UPPER AND LOWER FUNCTION
--CONVERT THE FIRST NAME TO LOWER CASE 
SELECT 
LOWER (first_name) AS first_name
FROM customers
--CONVERT THE first name TO upper CASE 
SELECT 
UPPER( first_name) AS last_name 
FROM customers
---------------------------------------
--TRIM FUNCTION
 --find customers whose first name contains leading and trailing spaces 
 SELECT 
 first_name ,
 LEN(first_name) ,
 LEN(TRIM(first_name))  AS len_TRIM_name
 FROM customers
 WHERE first_name != TRIM(first_name)
 ---------------------------------
 --REPLACE 
 SELECT 
 '123-456-7890' AS phone ,
 REPLACE('123-456-7890' , '-' , '') AS clean_phone
 --replace file extence from txt to csv
 SELECT 
 'report.txt',
 REPLACE ('report.txt' , '.txt' , '.csv' )
 ------------------------------------
 --LEN FUNCTION
 SELECT
 first_name ,
 LEN(first_name) AS LEN_NAME
 FROM customers
 ----------------------------------------
 --LEFT , RIGHT FUNCTION 
 SELECT 
 first_name ,
 --LEFT(TRIM(first_name) , 3),
 LEFT(first_name , 3 ),
 RIGHT(first_name , 2) 
 FROM customers
 -----------------------------------------
--SUBSTREING FUNCTION
SELECT 
first_name ,
SUBSTRING(TRIM(first_name) , 2 , LEN(first_name) ) 
FROM customers
------------------------------------------------------------
------------------------------------------------------------

--NUMRIC FUNCTION 

--ROUND FUNCTION 
SELECT 
3.657 ,
ROUND(3.657 , 2 ) AS ROUND_2 ,
ROUND(3.657 , 1 ) AS ROUND_1 ,
ROUND(3.657 , 0 ) AS ROUND_0 
------------------------------
--ABS FUNCTION 
SELECT
-10     AS negative ,
ABS(-10 )  AS  ABS_VALUE