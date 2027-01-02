# Write your MySQL query statement below
select round(count(a.player_id)/count(*),2) as fraction from Activity as a right join (select player_id,min(event_date) as event_date, count(*) as c from Activity group by player_id) as b
on a.player_id=b.player_id and datediff(a.event_date,b.event_date)=1;
