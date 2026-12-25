# Write your MySQL query statement below
select b.name as Department,a.name as Employee,a.salary as Salary 
from Employee as a,Department as b
where a.departmentId=b.id and a.salary=(select max(salary) from Employee WHERE departmentId = a.departmentId)