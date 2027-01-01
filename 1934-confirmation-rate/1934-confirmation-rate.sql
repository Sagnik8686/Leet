# Write your MySQL query statement below
select a.user_id,round(avg(case when b.action='timeout' or b.action is null then 0
else 1 end),2) as confirmation_rate
from Signups as a left join Confirmations as b
on a.user_id=b.user_id
group by a.user_id;