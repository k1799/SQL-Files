create table studends(
sid int primary key,
sname varchar,
phone bigint
)

select * from studends

create table students(
sid int primary key,
sname varchar,
department varchar
)

select * from students

ALTER TABLE studends RENAME COLUMN sphonde TO phone

create table employee(
id int primary key,
name varchar,
age int,
phone bigint
)

select * from employee

create table employees(
id int primary key,
name varchar,
age int,
salary decimal
)

select * from employees