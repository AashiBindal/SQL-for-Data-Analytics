--retrieve all customers from germany 
SELECT *
FROM customers
WHERE country = 'Germany' ;

--retrive all customers who are not from germany 
SELECT *
FROM customers
WHERE country! = 'Germany' ;

-- retreive all customers with a score greater than 500 
SELECT *
FROM customers
WHERE score > 500 ;

-- retreive all customers with a score greater than 500 or more 
SELECT *
FROM customers
WHERE score >= 500 ;

-- retreive all customers with a score less than 500 
SELECT *
FROM customers
WHERE score < 500 ;

-- retreive all customers with a score less than 500 OR MORE
SELECT *
FROM customers
WHERE score <= 500 


--Retrieve all customers who are from usa and have a score greator than 500
SELECT *
FROM customers
WHERE country = 'USA' AND score >500 

--Retrieve all customers who are  either from usa or have a score greator than 500
SELECT *
FROM customers
WHERE country = 'USA' OR score >500 


--retrive  all customers with a score not less than 500 

SELECT *
FROM customers
WHERE  NOT score <500 

--retrieve all cus whose score falls in the range btw 100 and 500 

SELECT *
FROM customers
WHERE score BETWEEN 100 AND  500  
--or
SELECT *
FROM customers
WHERE  score >= 100 AND  score <=500

--retrive all cus from either germany or usa

SELECT *
FROM customers
WHERE country IN ('Germany' , 'USA')

--find all customers whose first name start with 'M'
SELECT *
FROM customers
	where first_name LIKE 'M%'

	--find all cus whose first name ends with n
	SELECT *
	FROM customers
	WHERE 
	first_name LIKE '%n'

	--find all cus whose first name contains r 
	SELECT *
	FROM customers
	WHERE 
	first_name LIKE '%r%'

		--find all cus whose first name contains r in the 3rd pos
	SELECT *
	FROM customers
	WHERE 
	first_name LIKE '__r%'



