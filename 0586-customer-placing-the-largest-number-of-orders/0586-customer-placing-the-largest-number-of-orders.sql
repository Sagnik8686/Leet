# Write your MySQL query statement below
SELECT customer_number
FROM Orders
GROUP BY customer_number
HAVING COUNT(*)=(select max(total) from (
    select count(*) as total from Orders group by customer_number
) as temp);