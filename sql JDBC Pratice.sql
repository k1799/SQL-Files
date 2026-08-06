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

/*ithu la irrunthu nana class time la  sql image question pratice ithu image la downlods irruku*/

create table employe(
emp_id serial primary key,
emp_name varchar(100) not null,
dept_id int not null,
salary numeric(10,2) not null,
hire_date date not null,
genter varchar(10) not null,
city varchar(50) not null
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

alter table departments add constraint fk_manager
foreign key(manager_id)
references employe(emp_id);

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

/*ithu varaiku nana podathu class time la */

/*ithu la irrunthu chatgpt parthu podathu sql image question pratice ithu image la downlods irruku*/

create table department(
dept_id serial primary key,
dept_name varchar(100) not null,
location varchar(100) not null,
manager_id int
);

create table employs(
emp_id serial primary key,
emp_name varchar(100) not null,
dept_id int not null,
salary numeric(10,2) not null,
hire_date date not null,
gender varchar(10) not null,
city varchar(50) not null,

constraint fk_department
foreign key(dept_id)
references departments(dept_id)
);

alter table department
add constraint fk_manager
foreign key(manager_id)
references employs(emp_id);

insert into department(dept_name,location)
values
('IT','Chennai'),
('HR','Bangalore'),
('Finance','Hyderabad');

insert into employs(emp_name,dept_id,salary,hire_date,gender,city)
values
('Arjun',1,60000,'2022-01-15','Male','Chennai'),
('Bala',2,55000,'2021-06-10','Male','Bangalore'),
('Charan',1,70000,'2020-03-05','Male','Chennai'),
('Divya',3,65000,'2022-07-12','Female','Hyderabad'),
('Esha',2,50000,'2023-02-18','Female','Bangalore');

update department set manager_id=3 where dept_id=1

update department set manager_id=2 where dept_id=2

update department set manager_id=4 where dept_id=3

select * from department;

select * from employs;

/*Question 1
List all employees along with their department
name and location.*/
select e.emp_name,d.dept_name,d.location from employs e 
join department d on e.dept_id=d.dept_id;

/*Question 2
Employees whose salary is greater than 
average salary of their department*/
select emp_name,salary,dept_id from employs e 
where salary > (select avg(salary)from employs where dept_id=e.dept_id)

/*Question 3
Departments having more than 2 employees*/
select d.dept_name,count(e.emp_id) as total_employees from employs e
join department d on e.dept_id=d.dept_id group by d.dept_name having count(e.emp_id)>=2;

/*Question 4
Highest paid employee in each department*/
select * from employs e where salary = (select max(salary) from employs where dept_id=e.dept_id)

/*Question 5
Employees joined after average hire date*/
select * from employs where hire_date > (to_timestamp(
(
select avg(extract(epoch from hire_date)) from employs
)
)::date
);

/*Question 6
Department name and total salary where total salary >100000*/
select d.dept_name,sum(e.salary) as total_salary
from employs e join department d
on e.dept_id=d.dept_id
group by d.dept_name
having sum(e.salary)>100000;

/*Question 7
Function*/
create or replace function total_salary(p_dept int)
returns numeric
language plpgsql
as
$$
declare
total numeric;
begin

select sum(salary)
into total
from employs
where dept_id=p_dept;

return total;
end;
$$;

select total_salary(1);

/*Question 8
Procedure*/
create or replace procedure increase_salary(p_dept int)
language plpgsql
as
$$
begin

update employs
set salary=salary*1010
where dept_id=p_dept;

end;
$$;

call increase_salary(1);

select * from employs

/*Question 9
Employees who are not managers*/
select * from employs
where emp_id not in(
select manager_id
from department
);


/*Question 10
Employees earning more than minimum salary in IT department*/
select e.emp_name,d.dept_name,e.city from employs e
join department d on e.dept_id=d.dept_id where e.salary >
(
select min(salary)
from employs where dept_id=
(
select dept_id
from department where dept_name='IT'
)
);

/*ithu varaiku chatgpt soli theli va podathu*/