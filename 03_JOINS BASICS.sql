--retrieve all data from customers and orders as separate results 
--no join
SELECT *
FROM customers
SELECT *
FROM orders

/* get all cus along with ther orders ,
but only for customers who have placed an order */
--inner join
SELECT *
FROM customers
INNER JOIN orders
ON customers.id = orders.customer_id
--ON id = customer_id

SELECT 
c.id ,
first_name ,
order_id ,
sales
FROM customers AS c
INNER JOIN orders AS o 
ON c.id = o.customer_id

--left join 
--get all customers along with their orders , including those without orders 
SELECT *
FROM customers
LEFT JOIN orders
ON customers.id = orders.customer_id


--get all cus along with their orders ,
--including orders without matching customers 
--right join

SELECT 
c.id ,
c.first_name ,
o.order_id ,
o.sales 
FROM customers AS c 
RIGHT JOIN orders AS o
ON c.id = o.customer_id

--full join
--get all customers and all orders , even if there is no match 
SELECT *
FROM customers AS c 
FULL JOIN orders AS o
ON c.id = o.customer_id


--left anti join 
--get all customers who havent placed any order 
SELECT *
FROM customers
LEFT JOIN orders
ON customers.id = orders.customer_id
WHERE orders.customer_id is NULL 

--right anti join 
-- get all orders without matching customers 

SELECT *
FROM customers
 RIGHT JOIN orders
ON customers.id = orders.customer_id
WHERE customers.id is NULL 

--solve the same task using left join 

SELECT *
FROM orders
LEFT JOIN customers
ON customers.id = orders.customer_id
WHERE customers.id is NULL 

--full anti join 
-- find customers without orders 
--and orders without customers 


SELECT *
FROM orders
FULL JOIN customers
ON customers.id = orders.customer_id
WHERE customers.id is NULL OR
orders.customer_id IS NULL 

------------
SELECT *
FROM customers AS C 
LEFT JOIN orders  AS o
ON c.id = o.customer_id
WHERE o.customer_id is not null 

--cross join 

SELECT *
FROM customers
CROSS JOIN orders

--using salesDB , retrive a list of all orders , along with the related customers , product and employee details 
























