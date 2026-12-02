--FIND THE TOTAL NO. OF CUSTOMERS 
--find the total sales of all orders 
--find the avg of sales 
--find highest sales  of all order
--find the lowest sales 
SELECT 
customer_ID ,
COUNT(*) AS TOTAL_NO_ORDER ,
SUM (Sales) AS total_sales ,
AVG(Sales)  AS avg_sales   ,
MAX(Sales) as highest_sales ,
MIN(Sales) AS lowest_sales
FROM orders 
GROUP BY customer_id
