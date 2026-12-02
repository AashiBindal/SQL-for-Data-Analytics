SELECT
* FROM customers

SELECT 
    first_name ,
    country ,
    score 
FROM customers 

-- retrieve customers with a score not equal to 0 

 SELECT *
 FROM customers 
 WHERE  score != 0

 --retrieve customers from germany 

 SELECT *
 FROM customers
 WHERE country ='Germany'

  SELECT 
    id,
    country ,
    score 
 FROM customers
 WHERE country ='Germany'
 -- sort the result by the highest score first 
 SELECT *
 FROM customers
 ORDER BY score DESC 
  -- sort the result by the lowest  score first

   SELECT *
 FROM customers
 ORDER BY score ASC

 --nested order by 
  SELECT *
 FROM customers
 ORDER BY country ASC ,
          score DESC

  SELECT *
 FROM customers
 ORDER BY score ASC ,
          country ASC         
  
  --group by 
  SELECT 
  country ,
  SUM (score) AS total_score 
  FROM customers 
  GROUP BY country 
   
     SELECT 
  country ,
  first_name ,
  SUM (score) AS total_score 
  FROM customers 
  GROUP BY country ,first_name 
  ORDER BY total_score DESC 

  --find the total score and total number of customers for each country 

  SELECT 
  country,
  SUM(score) AS total_score ,
  COUNT (id)  AS total_customers 
  FROM customers 
  GROUP BY country 

  --having 
    SELECT 
  country,
  SUM(score) AS total_score ,
  COUNT (id)  AS total_customers 
  FROM customers 
  GROUP BY country 
  HAVING SUM(score)>800



   --having 
    SELECT 
  country,
  SUM(score) AS total_score ,
  COUNT (id)  AS total_customers 
  FROM customers 
  WHERE score >400 
  GROUP BY country 
  HAVING SUM(score)>800

  --find the avg score for each country considering only customers with a score not equal to 0 
  -- and return only those countries with an avg score greater than 430 
   
   SELECT 
      
      country ,
      AVG(score) AS avg_score 
FROM customers
WHERE score!= 0 
GROUP BY country  
HAVING AVG(score)>430 
   
 --distinct 
 SELECT DISTINCT 
 country 
 FROM customers

 --top
 SELECT TOP 3 *
 FROM customers

 --RETRIEVE the top 3 cus with highest scores

 SELECT  TOP 3*
 FROM customers
 ORDER BY score DESC 
 
  --RETRIEVE the lowest 2 cus based on scores

  SELECT TOP 2 *
  FROM customers 
  ORDER BY score ASC 

  --GET THE TWO MOST RECENT ORDERS 

  SELECT TOP 2 * 
  FROM orders
  ORDER BY order_date DESC 
  -- create table called person with col id , person_name , birth_date , phone 

   CREATE TABLE persons (
id INT NOT NULL ,
person_name VARCHAR(50) NOT NULL ,
birth_date DATE ,
phone VARCHAR (15) NOT NULL ,
CONSTRAINT pk_persons PRIMARY KEY(id)

) 
ALTER TABLE persons 
ADD email VARCHAR(50) NOT NULL ;

--REMOVE THE COL PHONE FROM THE PERSONS TABLE 

ALTER TABLE persons 
DROP COLUMN  phone ;

INSERT INTO  persons ( id , person_name , birth_date , email )
   VALUES (1 , 'AASHI' , NULL , 'aashibindal296@gmail.com' ) ,
          ( 2 , 'PRIYA' , NULL , 'priya123@gmail.com ')


INSERT INTO  persons ( id , person_name , birth_date , email )
   VALUES (3 , 'Ashi' , '2006-05-05' , 'aashibindal296@gmail.com' ) ,
          ( 4 , 'sneha' ,'2005-06-23' , 'priya123@gmail.com ')

INSERT INTO  persons ( id , person_name , birth_date , email )
   VALUES (5 , 'xyz' , '2006-05-05' , 'aashibindal296@gmail.com' ) ,
          ( 6 , 'npq' ,'2005-06-23' , 'priya123@gmail.com ')

 SELECT * FROM persons ;

 DROP TABLE persons;


 DROP TABLE IF EXISTS persons;

CREATE TABLE persons
(
    id INT NOT NULL,
    person_name VARCHAR(50) NOT NULL,
    birth_date DATE,
    phone VARCHAR(15) NOT NULL,
    CONSTRAINT pk_persons PRIMARY KEY(id)
);

ALTER TABLE persons
ADD email VARCHAR(50) NOT NULL;

ALTER TABLE persons
DROP COLUMN phone;

INSERT INTO persons (id, person_name, birth_date, email)
VALUES
(1, 'AASHI', NULL, 'aashibindal296@gmail.com'),
(2, 'PRIYA', NULL, 'priya123@gmail.com'),
(3, 'Ashi', '2006-05-05', 'aashibindal296@gmail.com'),
(4, 'Sneha', '2005-06-23', 'priya123@gmail.com'),
(5, 'XYZ', '2006-05-05', 'aashibindal296@gmail.com'),
(6, 'NPQ', '2005-06-23', 'priya123@gmail.com');

SELECT *
FROM persons;
INSERT INTO persons(id , person_name,email )
VALUES (7 , 'qwr' , 'qre@gmail.com' );

SELECT *
FROM persons;

--  INSERT DATA FROM customers into persons 

 /* INSERT INTO persons(id , person_name , birth_date , email )
SELECT 
id ,
first_name ,
NULL ,
'UNKNOWN'
FROM customers 

SELECT *FROM persons;*/ 

INSERT INTO persons (id, person_name, birth_date, email)
SELECT 
    c.id,
    c.first_name,
    NULL,
    'UNKNOWN'
FROM customers c
WHERE NOT EXISTS
(
    SELECT 1
    FROM persons p
    WHERE p.id = c.id
);
SELECT *
FROM persons;
--insert in customer 
INSERT INTO customers (id, first_name, country, score)
VALUES
(6, 'Anna', NULL, NULL),
(7, 'Sam', NULL, 100),
(8, 'Max', 'USA', NULL),
(9, 'Andreas', 'Germany', NULL),
(10, 'Sahra', NULL, NULL);

--UPDATE 
-- change the score of customer with ID 6 to 0 

UPDATE customers
SET score =0 
WHERE id = 6

 SELECT *
FROM customers
WHERE id=6 

 SELECT *
FROM customers

--Change the score of customer with id 10 to 0 and 
--update the country to uk

UPDATE customers
SET score=0 ,
    country = 'UK'
WHERE id= 10

SELECT *
FROM customers

--update all cus with a null score by setting their score to 0 

UPDATE customers
SET score = 0 
WHERE score is NULL 

SELECT *
FROM customers

--DELETE

--delete all customers with an id greater than 8 

DELETE FROM customers
where id>8

SELECT *
FROM customers

--DELETE ALL DATA FROM THE TABLE PERSON 

 TRUNCATE TABLE persons

 SELECT *
 FROM persons
