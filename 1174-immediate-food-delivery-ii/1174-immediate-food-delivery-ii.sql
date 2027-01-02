# Write your MySQL query statement below
select round(sum(case when t.order_date=t.customer_pref_delivery_date then 1 else 0 end)*100/count(*),2) as immediate_percentage from 
(select a.* from Delivery as a inner join 
    (
    SELECT customer_id, MIN(order_date) AS first_date
    FROM Delivery
    GROUP BY customer_id
    ) AS b
    on a.order_date=b.first_date and a.customer_id=b.customer_id
) as t;