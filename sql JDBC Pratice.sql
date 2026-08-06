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

create table employe(
emp_id serial primary key,
emp_name varchar(100) not null,
dept_id int not null,
salary numeric(10,2) not null,
hire_date date not null,
genter varchar(10) not null,
city varchar(50) not null,
CONSTRAINT fk_departments
FOREIGN KEY (dept_id)
REFERENCES departments(dept_id)
)

create table departments(
dept_id serial primary key,
dept_name varchar(100) not null,
location varchar(100) not null,
manager_id int not null
)

select * from departments

select * from employe

insert into departments(dept_name,location,manager_id) values
('IT','Chennai',1),
('HR','Banglore',2),
('Finance','Hyderbad',3)

insert into employe (emp_name,dept_id,salary,hire_date,genter,city) values
('Arjun',1,60000,'2022-01-15','Male','Chennai'),
('Bala',2,55000,'2021-06-10','Male','Banglore'),
('Charan',1,70000,'2020-03-05','Male','Chennai'),
('Divya',3,65000,'2022-07-12','Female','Hyderbad'),
('Esha',2,50000,'2023-02-18','Female','Banglore')

select e.emp_id,e.emp_name,e.salary,d.dept_name,d.location from departments d
inner join employe e on e.dept_id=d.dept_id

select * from employe where salary < (select * from employe avg(salary))
