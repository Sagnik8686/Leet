# Write your MySQL query statement below
select a.employee_id as employee_id,a.name as name,b.cnt as reports_count,b.age as average_age from Employees as a,(select reports_to,count(*) as cnt,round(avg(age),0) as age from Employees
group by reports_to
having reports_to is not null) as b
where a.employee_id=b.reports_to
order by a.employee_id asc;