# Write your MySQL query statement below
select a.request_at as 'Day',round(sum(case when a.status!='completed' then 1 else 0 end)/count(*),2) as 'Cancellation Rate'
from Trips as a
join users as b on a.client_id=b.users_id
join users as c on a.driver_id=c.users_id
where b.banned='No' and c.banned='No' and
a.request_at between "2013-10-01" and "2013-10-03"
group by a.request_at;