# Write your MySQL query statement below
select distinct a.num as ConsecutiveNums from Logs as a,Logs as b,Logs as c where a.num=b.num and b.num=c.num and b.id-a.id=1 and c.id-b.id=1;