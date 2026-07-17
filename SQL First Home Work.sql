CREATE TABLE Student (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    date_of_birth DATE
);

INSERT INTO Student (id,name,age,date_of_birth)
VALUES (1,'Arun',20,'2005-06-10');
VALUES (2, 'Priya', 22, '2003-02-15');

UPDATE student
SET age=23
WHERE id=2;


SELECT * FROM student;


create table employee(
empid serial PRIMARY KEY,
empname VARCHAR not null,
empage int CHECK(empage>18),
empsalary decimal DEFAULT(25000)
);

SELECT * FROM employee;

ALTER TABLE employee add column empinitial CHAR


SELECT * FROM classs;

create table classs(
sid serial PRIMARY KEY,
sname VARCHAR(50) not null,
age int check (age>18),
dob date not null,
fees bigint DEFAULT(20000)
)

insert into classs(sid,sname,age,dob)
values(1,'kannan',27,'01-07-1999')

alter table classs add COLUMN intime time default(CURRENT_TIMESTAMP)

UPDATE  classs set age =26

insert into classs 
values(50,'kannan',26,'02-07-1999',300000)

delete from classs where (sid = 50)

TRUNCATE table classs in column age

create table books(
bool_id int PRIMARY key,
title VARCHAR(100),
author VARCHAR(100),
published_year int
)

select * from books

alter table student add email varchar(100)
alter table student add phone_number varchar(15)

alter table employee rename column empage to age
alter table employee drop column empinitial

create table product(
pid int PRIMARY key,
pname VARCHAR(100),
category VARCHAR(100),
price DECIMAL(10,2),
stock int
)

select * from product

