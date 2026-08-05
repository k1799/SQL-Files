/*question4 kuriya answers*/

create table vehicle_details(
vehicle_id int primary key,
vehicle_name varchar(50),
vehicle_number varchar(50),
capacity int
)

create table delivery_details(
delivery_id int primary key,
product_name varchar(50),
shop_name varchar(50),
delivary_area varchar(50),
status varchar(50)
)

insert into vehicle_details values
(1,'Tata ace','TN58AB1234',1000),
(2,'Ashok Leyland','TN58CD5678',5000),
(3,'Eicher','TN58EF9012',7000)

begin;

insert into delivery_details values
(1,'Rice','ABC Store','Madurai','Completed'),
(2,'Sugar','XYZ Store','Chennai','Pending'),
(3,'Oil','Sri Store','Madurai','Completed')

commit;


create view completed_delivery as
select * from delivery_details
where status='Completed'

select * from completed_delivery

create index idx_delivery_area
on delivery_details(delivary_area)

begin;

delete from delivery_details
where delivery_id=3;

select * from delivery_details;

rollback;

select * from delivery_details;

grant select on delivery_details to kannan

select * from delivery_details
