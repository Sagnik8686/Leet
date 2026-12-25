-- # Write your MySQL query statement below
-- create table Person(
--     personId int  not null primary key,
--     lastName varchar(100) not null,
--     firstName varchar(100) not null
-- );
-- create table Address(
--     addressId int not null primary key,
--     personId int not null,
--     city varchar(100),
--     state varchar(100)
-- );

select
    p.firstName,
    p.lastName,
    a.city,
    a.state
from Person as p left join Address as a on p.personId=a.personId