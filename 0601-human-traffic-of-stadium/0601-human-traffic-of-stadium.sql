# Write your MySQL query statement below
select * from Stadium where id in (select a.id from Stadium as a,Stadium as b,Stadium as c where a.people>=100 
and b.people>=100 and c.people >=100
and a.id+1=b.id and a.id+2=c.id
union
select b.id from Stadium as a,Stadium as b,Stadium as c where a.people>=100 
and b.people>=100 and c.people >=100
and a.id+1=b.id and a.id+2=c.id
union
select c.id from Stadium as a,Stadium as b,Stadium as c where a.people>=100 
and b.people>=100 and c.people >=100
and a.id+1=b.id and a.id+2=c.id
)
order by visit_date asc;