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

/* ithu suma home work mathi kodutha tha podu irrukan*/
create table product(
pid int PRIMARY key,
pname VARCHAR(100),
category VARCHAR(100),
price DECIMAL(10,2),
stock int
)

/* ithu la irrunthu saturday revision class la soli koduthathu */
select * from product

create table hotel(hid int primary key,hname varchar unique,phonenumber bigint unique not null)
 
 
select * from newhotel
 
 
alter table hotel rename  to newhotel
 
alter table newhotel rename column hid to hotelid
 
 
alter table newhotel alter column  hotelid type  bigint
 
alter table newhotel add constraint nots check(hname='ram');
 
 
alter table newhotel drop column hname
 
 
drop table newhotel

/* ithu varaiku */
 
/*  ithu la irrunthu alter vachu eppadi pannalam nu */

create table attendance(sid varchar primary key,sname varchar not null)
 
 
alter table attendance add column mark int default(100)
 
alter table attendance add column age int check(age > 18)
 
 
select * from attendance
 
insert into attendance(sid,age,sname)values('s1',22,'rakesh')
 
 
insert into attendance values('s2','vinith',50,20)
 
 
update attendance set sname='mothi'
 
 
update attendance set age=30 where mark>51
 
 
delete from attendance where mark=100
 
 
select count(sid) from attendance

alter table employee_details add column color varchar
 
 
alter table employee drop column age
 
 
alter table employee alter column phonenumber type smallint
 
alter table employee alter column salary set default 15000
 
alter table employee alter column salary drop default
 
 
alter table employee rename column salary to empsalary
 
alter table employee rename to employee_details
 
 
alter table employee_details add constraint color_ not null;
 
 
alter table employee_details drop constraint
 
 
drop database sample2
 
 
drop table employee_details
 
truncate table employee 

/* ithu varaiku */

/* ithu la irrunthu join and sub query class la nadathunathu */

select e.emp_id,d.dept_name,e.emp_name,e.salary,d.dept_id  from department d left join employee e on e.dept_id=d.dept_id

CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
 
INSERT INTO department (dept_id, dept_name)
VALUES
(101, 'HR'),
(102, 'IT'),
(103, 'Finance'),
(104, 'Marketing');
 
 
select * from department
 
CREATE TABLE employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT,
    CONSTRAINT fk_department
        FOREIGN KEY (dept_id)
        REFERENCES department(dept_id)
);
 
 
INSERT INTO employee (emp_id, emp_name, salary, dept_id)
VALUES
(1, 'Arun', 35000, 101),
(2, 'Priya', 42000, 102),
(3, 'Karthik', 50000, 102),
(4, 'Divya', 38000, 103),
(5, 'Rahul', 45000, 104);
 
 
insert into employee values (7,'verra',70000,105)
 
 
insert into department values(106,'operation')
 
select * from employee
 
 
select e.emp_id,d.dept_name,e.emp_name,e.salary,d.dept_id  from department d inner join employee e on e.dept_id=d.dept_id

select * from employee where dept_id in (select dept_id from department where dept_name ='IT')


insert into employee_det select emp_id,emp_name,salary from employee where emp_name in(select emp_name from employee)

update employee set salary = (salary + salary/10) where emp_id in(select emp_id from employee where emp_id in (2,4))

delete from employee  where salary in(select salary from employee where salary > 45000)

select * from employee_det where exists (select emp_id from employee where emp_id >= 5) 

/* ithu varaiku */

/* ithu class la pratice join*/

create table customer(
cus_id int PRIMARY KEY,
cus_name VARCHAR not null
)

create table details(
det_id int primary key,
det_age int not null,
det_phone bigint not null
)


select *from customer
select *from details

insert into customer (cus_id,cus_name) 
values (1,'kannan'),
 (2,'vijay'),
 (3,'sai')

 insert into details (det_id,det_age,det_phone) 
values (4,'27',936151441000)
 (2,'51',92846213),
 (3,'26',965432189)

 select cus_id,cus_name,det_age,det_phone from customer c inner join details d on c.cus_id = d.det_id

select * from customer c left join details d on c.cus_id = d.det_id

select * from customer c right join details d on c.cus_id = d.det_id

/*ithu la irrunthu home work join and sub query*/

create table customers(
cus_id int primary key,
cus_name varchar,
city varchar(50)
)

create table orders(
ord_id int primary key,
cus_id int,
amount decimal(10,2),
CONSTRAINT fk_customers
FOREIGN KEY (cus_id)
REFERENCES customers(cus_id)
)

SELECT * from customers

SELECT * from orders

insert into customers VALUES
(1,'arun','vnr'),
(2,'vijay','chennai'),
(3,'ganapathy','kariyaikudi')

insert into orders VALUES
(101,1,6000),
(102,2,4500),
(103,3,8000),
(104,1,3000)

//ithu correct 
SELECT o.ord_id,c.cus_name,c.city,o.amount from orders o ,customers c where o.cus_id =c.cus_id and o.amount > 5000

//ithu suma another syntax
SELECT o.ord_id, c.cus_name,c.city,o.amount  FROM orders o,customers c WHERE o.cus_id = c.cus_id AND o.amount IN
(SELECT amount FROM orders WHERE amount > 5000)

create table departments(
dept_id int PRIMARY key,
dept_name varchar
)

create table employees(
emp_id int PRIMARY key,
emp_name varchar,
dept_id int,
salary decimal(10,2),
CONSTRAINT fk_departments
FOREIGN KEY (dept_id)
REFERENCES departments(dept_id)
)

select * from departments

select * from employees

INSERT INTO departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance')

INSERT INTO employees VALUES
(101, 'Ravi', 1, 35000),
(102, 'Arun', 2, 40000),
(103, 'Priya', 1, 28000),
(104, 'Kumar', 1, 50000)

//ithu correct
SELECT e.emp_name,d.dept_name,e.salary from employees e,departments d where e.dept_id = d.dept_id and e.salary > 30000 and d.dept_name ='HR'

//ithu suma another syntax
SELECT e.emp_name,d.dept_name, e.salary FROM employees e, departments d WHERE e.dept_id = d.dept_id AND e.salary IN
(SELECT salary FROM employees WHERE salary > 30000) AND d.dept_name = 'HR'

SELECT ord_id,cus_id,amount from orders where amount > (SELECT avg(amount) from orders)

/*ithu varaiku date 20..26*/