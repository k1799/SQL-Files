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

CREATE TABLE departme (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
 
INSERT INTO departme (dept_id, dept_name)
VALUES
(101, 'HR'),
(102, 'IT'),
(103, 'Finance'),
(104, 'Marketing');
 
 
select * from departme
 
CREATE TABLE employes (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT,
    CONSTRAINT fk_department
        FOREIGN KEY (dept_id)
        REFERENCES departme(dept_id)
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
 
select * from employes
 
 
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

/*ithu varaiku home work date 20-7-26*/

/* ithu la irrunthu operators and clauses class la nadathunathu */

CREATE TABLE student (
    id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    class INT,
    marks INT,
    city VARCHAR(50),
    phone VARCHAR(15)
);
 
INSERT INTO student (name, class, marks, city, phone)
VALUES
('Arun', 10, 85, 'Madurai', '9876543210'),
('Kavi', 10, 70, 'Chennai', NULL),
('Raja', 11, 90, 'Trichy', '9123456780'),
('Anu', 10, 65, 'Madurai', NULL),
('Priya', 9, 95, 'Salem', '9876501234'),
('Vijay', 11, 55, 'Coimbatore', NULL),
('Divya', 10, 88, 'Chennai', '9988776655'),
('Surya', 12, 76, 'Madurai', '9871234567');
 
select * from student
 
select  name , marks + 10 as new_mark from student
select name , marks - 30 as new_mark from student
select name , marks * 2 from student
select name , marks / 2 from student
select name , marks % 2 from student
 
select * from student where city = 'Madurai'
select * from student where city != 'Madurai'
select * from student where marks > 80
select * from student where marks < 80
select * from student where marks >= 70
select * from student where marks <= 90
 
 
select * from student where class = 10 and marks >= 80
select * from student where city = 'Madurai' or city = 'Chennai'
select * from student where not class = 10
 
 
select * from student where city in('Madurai')
select * from student where marks between 60 and 90
 
select * from student where name like 'A%'
select * from student where name like '%n'
select * from student where name like '%i%'
select * from student where name like '_r%'
select * from student where phone is null
select * from student where phone is not null
 
select 'Hello ' || name as welcome from student
select marks :: text from student
 
 
select * from student
select * from student where class = 10
 
 
select city, count (*) from student group by city
select city, count (*) from student group by city having count(*) >1
select * from student order by marks desc
select distinct city from student
select * from student limit 3
select * from student offset 3

/*ithu varaiku operators and clauses nadathu nathu*/

/*ithu la irrunthu sub query pratice */

create table emplyoe(
emp_id int primary key,
emp_name varchar(50),
department varchar(50),
salary decimal(10,2)
)

insert into emplyoe values
(1,'kannan','IT',30000),
(2,'Arun','HR',25000), 
(3,'Vijay','IT',40000), 
(4,'Rahul','Sales',20000), 
(5,'Siva','HR',35000)

select * from emplyoe

CREATE TABLE employe_details
( emp_id INT, 
emp_name VARCHAR(50), 
salary DECIMAL(10,2) 
)

select * from employe_details

insert into employe_details(emp_id,emp_name,salary) select emp_id,emp_name,salary from emplyoe where department = ( select department from emplyoe where emp_name = 'kannan')

update emplyoe set salary =salary + 5000 where salary = (select max(salary) from emplyoe)

delete from emplyoe where salary = (select min (salary) from emplyoe)

CREATE TABLE departmen
(
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
)

INSERT INTO departmen VALUES
(101,'IT'),
(102,'HR'),
(103,'Sales')

CREATE TABLE employ
(
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    dept_id INT,
    salary DECIMAL(10,2)
)

INSERT INTO employ VALUES
(1,'Kannan',101,30000),
(2,'Arun',102,25000),
(3,'Vijay',101,40000),
(4,'Rahul',103,20000)

select * from departmen

select * from employ

update employ set salary = salary + 2000 where dept_id = (select dept_id from departmen where dept_name = 'IT')

delete from employ where dept_id = (select dept_id from departmen where dept_name = 'HR')

/*ithu varaiku sub query pratice */

 
/*  ithu la irrunthu function and replace vachu eppadi pannalam nu */

CREATE or REPLACE FUNCTION addition(a int , b int)
RETURNS int
LANGUAGE plpgsql
as $$
begin
return a+b;
end;
$$;

select addition(10,10)

create or replace FUNCTION display()
returns VARCHAR
as $$
declare
nam varchar;
begin
select max(salary)  into nam from employ;
return nam;
end;
$$
language plpgsql;

select display()

create table stud(
id int,
name varchar,
age int
)

create or replace PROCEDURE inserted(stu_id int,stu_name varchar,stu_age int)
language plpgsql
as $$
begin
insert into stud values(stu_id,stu_name,stu_age);
end;
$$;

call inserted(1,'kannan',27)

select * from stud

CREATE OR REPLACE PROCEDURE updated(s_id INT, s_name VARCHAR)
LANGUAGE plpgsql
AS
$$
BEGIN
UPDATE stud SET name = s_name WHERE id = s_id;
RAISE NOTICE 'Updated Successfully: %', s_name;
END;
$$;

DROP PROCEDURE updated(INT, VARCHAR);

call updated(1,'vijay')

/*ithu la irrunthu condition code*/
create or replace PROCEDURE theader(age int)
LANGUAGE plpgsql
as $$
begin
if age>18 then raise notice 'entered cinema  ';
else  raise notice 'not entered';
end if;
end;
$$;


call theader(19)


create or replace PROCEDURE grade(mark int)
LANGUAGE plpgsql
as $$
DECLARE
engrage varchar := 'improve your study';
begin
if mark>90 then raise notice 'A grade Mark = % %',mark,engrage;
elsif mark>50 and mark<89 then raise notice 'B grade Mark = % %',mark,engrage;
else raise notice 'C grade Fail mark = % %',mark,engrage;
end if;
end;
$$;

call grade(45)
/*ithu varaiku nana poda codition query*/

/*General case coding*/
select * from employ

select emp_name,salary,
case

when salary>10000 and salary<25000 then 'low salary'
when salary>50 then 'good salary' end status 
from employ order by salary

/*Simple case coding*/
create or replace procedure 


/*while loop concept*/
do $$
DECLARE
num int :=0;
name varchar:='kannan';
begin
while num<10 loop
raise notice 'there is loop % %',num,name;
num=num+1;
end loop;
end;
$$;

/*for loop concept*/

do $$
begin
for a in 10..20 loop
raise notice 'the value loop %',a;
end loop;
end;
$$;

do $$
DECLARE
name record;
begin
for name in select emp_name from employ where emp_name like'%a%' loop 
raise notice 'employee name %',name.emp_name;
end loop;
end $$;
/*ithu varaiku nana poda general case,simple case while loop for loop query*/



/*ithu la irrunthu sir poda example condition,general case,simple case,while loop,for loop*/
create or replace procedure project(name varchar)
language plpgsql
as $$
begin
if name='kanna'or name='verra'
then
raise notice 'completed project %',name;
else
raise notice 'not completed project %',name;
end if;
end;
$$;
 
call project('verra')
 
 
create or replace procedure grade(mark int)
language plpgsql
as $$
declare
name varchar :='study well';
begin
if mark>90 then raise notice 'a grade %',name;
elsif mark>50 and mark <89 then raise notice 'b grade %',name;
else raise notice 'failllll %',name;
end if;
end;
$$;
 
 
call grade(92)
 
 
 
select * from employee
 
 
 
select emp_name,salary,
case
 
when salary > 10000 and salary < 20000 then 'good salary'
when salary> 20000 and salary <= 40000  then 'high salary'
when salary > 44000 then 'very high salary ' end status
from employee  order by salary
 
 
select * from j55
 
 
select name,bloodgroup,
case bloodgroup
 
when 'o+' then 'rare bllod'
when 'a+' then 'easy bllood'
when 'a1-' then 'high bliood'
 
end bllodstatus from j55

create or replace procedure vote(age int)
language plpgsql
as $$
begin
if age>18
then
raise notice 'entereddd';
else
raise notice 'not entered';
end if;
end;
$$;
 
 
 
create or replace procedure marks(mark int)
language plpgsql
as $$
begin
if mark>90 then raise notice 'o grade';
elsif mark>70 and mark<89 then raise notice 'a grade';
else raise notice 'b grade';
end if;
end;
$$;
 
 
 
 
 
select ename,salary, case
WHEN salary>=0 and salary <11000 then 'low salary'
when salary > 11000 and salary <21000 then 'middle salary'
ELSE 'good salary 'end salarydetails
from employees
 
 
 
 
 
 
CREATE OR REPLACE PROCEDURE day_name(
    p_day INT
)
LANGUAGE plpgsql
AS
$$
BEGIN
    CASE  p_day
        WHEN 1 THEN
            RAISE NOTICE 'Monday';
        WHEN 2 THEN
            RAISE NOTICE 'Tuesday';
        WHEN 3 THEN
            RAISE NOTICE 'Wednesday';
        ELSE
            RAISE NOTICE 'Invalid Day';
    END CASE;
END;
$$;

do $$

declare

num int:=0;

name varchar:='kannan';

begin

while num<10 loop

raise notice 'the num is % %',num,name;

num :=num+1;

end loop;

end $$;

 

 

do $$

begin

for a in 20..40 loop

raise notice 'the value loop %',a;

end loop;

end $$;

 

 

 

do $$

begin

for a in reverse 50..40 loop

raise notice 'the value loop %',a;

end loop;

end $$;

 

 

 

select * from employee

 

 

do $$

declare

name record;

begin

for name in select emp_name from employee  where emp_name like '%a%' or emp_name like '%A%' loop

raise notice 'employee name %',name.emp_name;

end loop;

end $$;

do $$
declare
f employees;
begin
for f in select eid,ename from employees where eid >=4
loop
raise notice '% ,%',f.eid,f.ename;
end loop;
end;
$$;
 
 
 
 
do $$
begin
for i in reverse  30..25 loop
raise notice 'countsss %',i;
end loop;
end;
$$;
 
 
 
 
 
do $$
begin
for i in   10..25 loop
raise notice 'countsss %',i;
end loop;
end;
$$;

/*ithu la varaiku sir poda example condition,general case,simple case,while loop,for loop*/



/*ithu home work 1.attendance tracking 3-8-2026*/

create table attendance(
attendance_id serial primary key,
emp_id int,
attendance_date date,
status text
)

insert into attendance(emp_id,attendance_date,status)
values
(101,'2020-08-01','present'),
(101,'2026-08-02','Absent'),
(101,'2026-08-03','Absent'),
(102,'2026-08-01','Late'),
(102,'2026-08-02','Absent'),
(103,'2026-08-01','Present'),
(103,'2026-08-02','Present')

select * from attendance

create or replace procedure count_absent_days()
language plpgsql
as $$
declare
rec record;
begin
for rec in
select emp_id,
count (*) as absent_days
from attendance
where status = 'Absent'
group by emp_id loop
raise notice 'Employee Id: %,Absent Days: %',
rec.emp_id,
rec.absent_days;
end loop;
end;
$$;

call count_absent_days()

create or replace function update_late_to_present()
returns void
language plpgsql
as $$
begin
update attendance
set status='present'
where status='late';
end;
$$;

select update_late_to_present()

select emp_id,
count (*) filter (where status='Absent') as absent_days,

case
when count (*) filter (where status='Absent') <=2
then 'good'

when count (*) filter (where status='Absent') between 3 and 5
then 'average'

else 'poor'

end as attendance_summary

from attendance
group by emp_id

/*2.Library Book Management home work 3-8-2026*/

create table book(
book_id serial primary key,
title text,
author text,
copies int
)

INSERT INTO book(title,author,copies)
VALUES
('Java','James',6),
('Python','Guido',2),
('C Programming','Dennis',0),
('SQL','Oracle',5)

alter table book add column status text

create or replace function issue_book(p_book_id int)
returns void
LANGUAGE plpgsql
as $$
begin

if (select copies from book where book_id=p_book_id)>0 then
update book
set copies=copies-1
where book_id=p_book_id;

else 
raise notice 'book out of stock';
end if;
end;
$$;

select issue_book(1)

create or replace procedure update_book_status()
language plpgsql
as $$
declare 
rec record;
begin
for rec in select * from book loop

if rec.copies=0 then
update book
set status='out of stock'
where book_id=rec.book_id;

end if;
end loop;
end;
$$;

CALL update_book_status();

select book_id,
title,
copies,
case
when copies>5 then 'available'
when copies between 1 and 5 then 'limited'
else 'out of stock'
end as availability
from book
order by book_id

CREATE OR REPLACE FUNCTION check_book(bookid INT)
RETURNS TEXT
LANGUAGE plpgsql
AS $$
DECLARE
bookcopies INT;

BEGIN

SELECT copies
INTO bookcopies
FROM book
WHERE book_id=bookid;

IF bookcopies>0 THEN

RETURN 'Available';

ELSE

RETURN 'Not Available';

END IF;

END;
$$;

SELECT check_book(1);

SELECT check_book(3);

select * from book


create table doctor(docid int primary key,docname varchar,docnumber bigint)

create table doctattendance(did int primary key,dname varchar,attentance time)

create or replace function inserded()
returns trigger
language plpgsql
as $$
begin
insert into doctattendance(did,dname,attentance) values(new.docid,new.docname,current_time);
return new;
end;
$$;

create trigger insert after insert on doctor for each row execute function inserded()


insert into doctor values(3,'kannan',9361514413)


select * from doctattendance


/*ithu la irrunthu ithu varaiku sir trigger concept use pani poda quert*/
create table doctor(docid int primary key,docname varchar not null,phonenumber bigint not null unique,age int not null )
 
 
 
create table docattendance (docid int ,dname varchar,attendance time)
 
create or replace function inserted()
returns trigger
language plpgsql
as $$
begin
insert into docattendance(docid,dname,attendance)values(new.docid,new.docname,current_time);
return new;
end;
$$;
 
 
create trigger insert after insert on doctor for each row execute function inserted()
 
 
insert into doctor values (1,'veera',86868668,21)
 
 
select * from docattendance


K Sankari
10:38 AM
create or replace function viewed()

returns trigger

language plpgsql

as $$

declare

f record;

begin

for f in select * from doctor loop

raise notice 'the given % : name %',f.docid,f.docname;

end loop;

return f;

end;

$$;

create trigger selectedd after insert on doctor for each row execute function viewed()

/*ithu varaiku sir trigger concept use pani poda quert*/

/*itu la irrunthu trigger home work*/

create table employess(
emp_id int primary key,
emp_name varchar,
salary decimal(10,2)
)


create or replace function check_insert_salary()
returns TRIGGER 
language plpgsql
as $$
begin
if new.salary < 10000 then new.salary := 10000;
end if;
return new;
end;
$$;

create trigger trg_before_insert_employee
before insert
on employess
for each row
execute function check_insert_salary();

create or replace function check_update_salary()
returns trigger
language plpgsql
as $$
begin
if new.salary < 10000 then
raise EXCEPTION 'salary cannot be less than 10000';
end if;
return new;
end;
$$;

create trigger trg_before_update_employee
before update
on employess
for each row execute function check_update_salary();

create or replace procedure employeemenu(
p_choice int,
p_id int,
p_name varchar,
p_salary numeric
)
language plpgsql
as $$

begin
if p_choice = 1 then

insert into employess
values(p_id,p_name,p_salary);

elsif p_choice = 2 then

update employess
set salary = p_salary
where emp_id = p_id;

elsif p_choice =3 then

delete from employess
where emp_id = p_id;

elseif p_choice = 4 then

raise notice 'Use: select * from employess';

else 

raise notice 'Exit program';

end if;

end;

$$;


call employeeMenu(1,1,'kannan',5000)

SELECT * FROM employess;

CALL EmployeeMenu(1,2,'Arun',25000)

CALL EmployeeMenu(2,2,NULL,5000)

CALL EmployeeMenu(2,2,NULL,35000)

CALL EmployeeMenu(3,1,NULL,NULL)

ithu suma testing
SELECT tgname
FROM pg_trigger
WHERE tgrelid = 'employess'::regclass;

UPDATE employess
SET salary = 5000
WHERE emp_id = 1;

DROP TRIGGER IF EXISTS trg_before_update_employee
ON employess;

CREATE TRIGGER trg_before_update_employee
BEFORE UPDATE
ON employess
FOR EACH ROW
EXECUTE FUNCTION check_update_salary();

SELECT * FROM employess;

UPDATE employess
SET salary = 5000
WHERE emp_id = 2;

CALL employeemenu(1,4,'Ravi',5000);

CALL employeemenu(2,3,NULL,5000);

CALL employeemenu(2,3,NULL,20000);

CALL employeemenu(3,3,NULL,NULL);

/*ithu varaiku trigger home work*/


/*ithu la irrunthu index concept pratice*/

CREATE TABLE employeess (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    department VARCHAR(30),
    salary NUMERIC(10,2),
    city VARCHAR(30)
);


INSERT INTO employeess VALUES
(1,'Employee1','HR',25000,'Chennai'),
(2,'Employee2','IT',26000,'Madurai'),
(3,'Employee3','Sales',27000,'Coimbatore'),
(4,'Employee4','Finance',28000,'Trichy'),
(5,'Employee5','HR',29000,'Salem'),
(6,'Employee6','IT',30000,'Chennai'),
(7,'Employee7','Sales',31000,'Madurai'),
(8,'Employee8','Finance',32000,'Coimbatore'),
(9,'Employee9','HR',33000,'Trichy'),
(10,'Employee10','IT',34000,'Salem'),
(11,'Employee11','Sales',35000,'Chennai'),
(12,'Employee12','Finance',36000,'Madurai'),
(13,'Employee13','HR',37000,'Coimbatore'),
(14,'Employee14','IT',38000,'Trichy'),
(15,'Employee15','Sales',39000,'Salem'),
(16,'Employee16','Finance',40000,'Chennai'),
(17,'Employee17','HR',41000,'Madurai'),
(18,'Employee18','IT',42000,'Coimbatore'),
(19,'Employee19','Sales',43000,'Trichy'),
(20,'Employee20','Finance',44000,'Salem'),
(21,'Employee21','HR',45000,'Chennai'),
(22,'Employee22','IT',46000,'Madurai'),
(23,'Employee23','Sales',47000,'Coimbatore'),
(24,'Employee24','Finance',48000,'Trichy'),
(25,'Employee25','HR',49000,'Salem'),
(26,'Employee26','IT',50000,'Chennai'),
(27,'Employee27','Sales',51000,'Madurai'),
(28,'Employee28','Finance',52000,'Coimbatore'),
(29,'Employee29','HR',53000,'Trichy'),
(30,'Employee30','IT',54000,'Salem'),
(31,'Employee31','Sales',55000,'Chennai'),
(32,'Employee32','Finance',56000,'Madurai'),
(33,'Employee33','HR',57000,'Coimbatore'),
(34,'Employee34','IT',58000,'Trichy'),
(35,'Employee35','Sales',59000,'Salem'),
(36,'Employee36','Finance',60000,'Chennai'),
(37,'Employee37','HR',61000,'Madurai'),
(38,'Employee38','IT',62000,'Coimbatore'),
(39,'Employee39','Sales',63000,'Trichy'),
(40,'Employee40','Finance',64000,'Salem'),
(41,'Employee41','HR',65000,'Chennai'),
(42,'Employee42','IT',66000,'Madurai'),
(43,'Employee43','Sales',67000,'Coimbatore'),
(44,'Employee44','Finance',68000,'Trichy'),
(45,'Employee45','HR',69000,'Salem'),
(46,'Employee46','IT',70000,'Chennai'),
(47,'Employee47','Sales',71000,'Madurai'),
(48,'Employee48','Finance',72000,'Coimbatore'),
(49,'Employee49','HR',73000,'Trichy'),
(50,'Employee50','IT',74000,'Salem'),
(51,'Employee51','Sales',75000,'Chennai'),
(52,'Employee52','Finance',76000,'Madurai'),
(53,'Employee53','HR',77000,'Coimbatore'),
(54,'Employee54','IT',78000,'Trichy'),
(55,'Employee55','Sales',79000,'Salem'),
(56,'Employee56','Finance',80000,'Chennai'),
(57,'Employee57','HR',81000,'Madurai'),
(58,'Employee58','IT',82000,'Coimbatore'),
(59,'Employee59','Sales',83000,'Trichy'),
(60,'Employee60','Finance',84000,'Salem'),
(61,'Employee61','HR',85000,'Chennai'),
(62,'Employee62','IT',86000,'Madurai'),
(63,'Employee63','Sales',87000,'Coimbatore'),
(64,'Employee64','Finance',88000,'Trichy'),
(65,'Employee65','HR',89000,'Salem'),
(66,'Employee66','IT',90000,'Chennai'),
(67,'Employee67','Sales',91000,'Madurai'),
(68,'Employee68','Finance',92000,'Coimbatore'),
(69,'Employee69','HR',93000,'Trichy'),
(70,'Employee70','IT',94000,'Salem'),
(71,'Employee71','Sales',95000,'Chennai'),
(72,'Employee72','Finance',96000,'Madurai'),
(73,'Employee73','HR',97000,'Coimbatore'),
(74,'Employee74','IT',98000,'Trichy'),
(75,'Employee75','Sales',99000,'Salem'),
(76,'Employee76','Finance',100000,'Chennai'),
(77,'Employee77','HR',101000,'Madurai'),
(78,'Employee78','IT',102000,'Coimbatore'),
(79,'Employee79','Sales',103000,'Trichy'),
(80,'Employee80','Finance',104000,'Salem'),
(81,'Employee81','HR',105000,'Chennai'),
(82,'Employee82','IT',106000,'Madurai'),
(83,'Employee83','Sales',107000,'Coimbatore'),
(84,'Employee84','Finance',108000,'Trichy'),
(85,'Employee85','HR',109000,'Salem'),
(86,'Employee86','IT',110000,'Chennai'),
(87,'Employee87','Sales',111000,'Madurai'),
(88,'Employee88','Finance',112000,'Coimbatore'),
(89,'Employee89','HR',113000,'Trichy'),
(90,'Employee90','IT',114000,'Salem'),
(91,'Employee91','Sales',115000,'Chennai'),
(92,'Employee92','Finance',116000,'Madurai'),
(93,'Employee93','HR',117000,'Coimbatore'),
(94,'Employee94','IT',118000,'Trichy'),
(95,'Employee95','Sales',119000,'Salem'),
(96,'Employee96','Finance',120000,'Chennai'),
(97,'Employee97','HR',121000,'Madurai'),
(98,'Employee98','IT',122000,'Coimbatore'),
(99,'Employee99','Sales',123000,'Trichy'),
(100,'Employee100','Finance',124000,'Salem');

explain analyse
select * from employeess where emp_id = 98

create index searchin
on employeess(emp_id);
explain analyse
select * from employeess where emp_id = 98

/*ithu varaiku index*/

/*ithu la irrunthu view concept pratice*/

create or replace view employe_view as
select emp_id,emp_name,department,salary from employeess

select * from employe_view

SELECT * FROM employe_view
WHERE salary > 50000;

/*inner join using view concept*/
CREATE TABLE sales (
    sale_id INT PRIMARY KEY,
    emp_id INT,
    total_sales NUMERIC,
    FOREIGN KEY (emp_id)
        REFERENCES employeess(emp_id)
);

INSERT INTO sales VALUES
(1, 1, 10000),
(2, 2, 15000),
(3, 3, 20000),
(4, 4, 12000),
(5, 5, 18000),
(6, 6, 25000),
(7, 7, 17000),
(8, 8, 22000),
(9, 9, 30000)

create or replace view onlysal as
select e.emp_name,e.emp_id,e.department,s.total_sales select from employeess e
inner join sales s on e.emp_id = s.emp_id

select * from onlysal

/*ithu varaiku view*/

/*ithu la irrunth DCL concept pratice*/

select current_user

create user kannan

create table dclpro(pid int primary key,pname varchar)

grant insert,select,update on dclpro to kannan

select * from dclpro

insert into dclpro values(2,'kannan')

update dclpro set pname = 'kannan'

revoke update on dclpro from kannan

/*ithu varaiku DCL*/

/*ithu la irrunth TCL concept pratice*/

create table accounts(acc_no int primary key,acc_name varchar,balance numeric)

select * from accounts

insert into accounts values
(101,'vijay',50000),
(102,'kannan',50000)

begin;

update accounts
set balance=balance-10000
where acc_no=101;
commit
savepoint depit

rollback to SAVEPOINT depit

/*ithu varaiku TCL*/

/*ithu la irrunthu index,view,TCL and DCL concept home work*/

/*Question:1 Create a table bank_account. Insert some records. 
Update balance but rollback the transaction.*/  

create table bank_account(
acc_no int primary key,
cus_name varchar(50),
balance numeric(10,2)
)

insert into bank_account values
(1,'kannan',10000),
(2,'kumar',15000),
(3,'priya',20000)

begin;

update bank_account
set balance = 12000
where acc_no = 1;

select * from bank_account

rollback


/*Question:2 Create a view to show only employee names and 
give SELECT permission on that view to user guest.*/

create table employs(
emp_id int primary key,
emp_name varchar(50),
salary numeric(10,2)
)

insert into employs values
(1,'kannan',10000),
(2,'sai',15000),
(3,'vijay',20000)

/*Question:3 Create a menu-driven program using SQL to perform the following operations on a VIEW:
Create a View Display Data from the View Update Data using the View Drop the View Exit 
ana intha third question ku mela irukura table and values use panikuram*/

create or replace view employe_name as
select emp_name
from employs

grant select on employe_name to kannan

select * from employe_name

create or replace view emp_view as
select emp_id,emp_name
from employs

SELECT * FROM emp_view

update emp_view
set emp_name='arun'
where emp_id=1

drop view emp_view

/*Question:4 Create a database for Transport Company. Tables: 
vehicle_details Columns: vehicle_id, vehicle_name, vehicle_number, capacity delivery_details 
Columns: delivery_id, product_name, shop_name, delivery_area, status Tasks: 
Create a view to show only completed deliveries. 
Create an index on delivery_area. Insert 3 delivery records and use COMMIT. 
Delete one delivery record and use ROLLBACK.
Create one user and give only SELECT permission on delivery_details.*/

/*intha question ku transport_company database la  answer irukum*/
create database transport_company

/*ithu varaiku index,view,TCL and DCl*/



/*Program questions Online Shopping System Features: 
Purchase Product  Reduce Stock Commit/Rollback 
Product View Grant Customer Read Permission*/

create table products(
product_id int primary key,
product_name varchar(50),
stock int,
price numeric(10,2)
)

INSERT INTO products VALUES
(1,'Laptop',10,50000),
(2,'Mouse',20,500),
(3,'Keyboard',15,1000)

select * from products

begin;

update products
set stock = stock-2
where product_id = 1;

commit;

begin; 

update products
set stock = stock-2
where product_id=1;

rollback;

grant select on products to kannan


select * from products

revoke select on products from kannan

/*ithu varaiku antha products question kana answer*/

/*pratice for all concept*/
CREATE TABLE productss(
    product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(30),
    stock INT,
    price NUMERIC(10,2)
);

CREATE TABLE customerss(
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(30)
);

CREATE TABLE orderss(
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_id INT,
    quantity INT,
	CONSTRAINT fk_customers
    FOREIGN KEY(customer_id) 
	REFERENCES customerss(customer_id),
	CONSTRAINT fk_products
    FOREIGN KEY(product_id) 
	REFERENCES productss(product_id)
);

INSERT INTO productss VALUES
(1,'Laptop','Electronics',10,50000),
(2,'Mouse','Electronics',20,500),
(3,'Keyboard','Electronics',15,1000);

INSERT INTO customerss VALUES
(101,'Kannan','Madurai'),
(102,'Ravi','Chennai');

INSERT INTO orderss VALUES
(1,101,1,2),
(2,102,2,3);

/*TCL start from*/
BEGIN;

UPDATE productss
SET stock = stock - 2
WHERE product_id=1;

COMMIT;

BEGIN;

UPDATE productss
SET stock = stock - 2
WHERE product_id=1;

ROLLBACK;

/*TCL end*/

/*Join start from*/

SELECT
o.order_id,
c.customer_name,
p.product_name,
o.quantity
FROM orders o
JOIN customerss c
ON o.customer_id=c.customer_id
JOIN productss p
ON o.product_id=p.product_id;

/*join end*/

/*subquery start from*/

SELECT *
FROM productss
WHERE price=
(
SELECT MAX(price)
FROM productss
);

SELECT *
FROM productss
WHERE stock=
(
SELECT MIN(stock)
FROM productss
);

SELECT *
FROM productss
WHERE price>
(
SELECT AVG(price)
FROM productss
);

/*subquery end*/

/*view start from*/

CREATE VIEW product_view AS
SELECT product_name,price,stock
FROM productss;

SELECT * FROM product_view;

/*view end*/

/*DCL start from*/

GRANT SELECT
ON product_view
TO customer1;

REVOKE SELECT
ON product_view
FROM customer1;

/*DCL end*/

/*Aggregate Functions start from*/

SELECT COUNT(*) FROM productss;
SELECT SUM(stock) FROM productss;
SELECT AVG(price) FROM productss;
SELECT MAX(price) FROM productss;
SELECT MIN(price) FROM productss;

/*Aggregate Functions end*/

/*order by start from*/
SELECT *
FROM productss
ORDER BY price DESC;
/*order by end*/

/*group by start from*/
SELECT category,
COUNT(*)
FROM productss
GROUP BY category;
/*group by end*/