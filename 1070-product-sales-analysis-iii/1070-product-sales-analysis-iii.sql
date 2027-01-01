# Write your MySQL query statement below
SELECT s.product_id, 
       t.first_year,
       s.quantity,
       s.price
FROM Sales AS s
JOIN (
    SELECT product_id, MIN(year) AS first_year
    FROM Sales
    GROUP BY product_id
) AS t
on s.product_id=t.product_id
and s.year = t.first_year;