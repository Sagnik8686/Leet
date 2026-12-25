# Write your MySQL query statement below
select b.id as Id from Weather as a, Weather as b where a.temperature<b.temperature and datediff(b.recordDate,a.recordDate)=1; 