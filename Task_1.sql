Create table employee(
employee_id serial primary key,
first_name varchar,
last_name varchar,
depertment_id int
);

select * from employee

insert into employee(first_name, last_name, depertment_id)
values('Rahul','Sharma',101),
('Priya','Metha',102),
('Ankit','Verma',103),
('Simran','Kaur',Null),
('Aman','Singh',101)


Create table Departments(
department_id int,
depertment_name varchar
);

select * from Departments

Insert into Departments(department_id, depertment_name)
values(101,'sales'),
(102,'Marketing'),
(103,'IT'),
(104,'HR');


----inner join

select e.employee_id, e.first_name, e.last_name, d.depertment_name from employee e
inner join Departments d 
on e.depertment_id = d.department_id;

---left join
select  e.employee_id, e.first_name, e.last_name, d.depertment_name from employee e 
left join Departments d
on e.depertment_id = d. department_id

----Right join
select  e.employee_id, e.first_name, e.last_name, d.depertment_name, d.department_id from employee e 
Right join Departments d
on e.depertment_id = d. department_id

----full join
select  e.employee_id, e.first_name, e.last_name, d.depertment_name, d.department_id from employee e 
full join Departments d
on e.depertment_id = d. department_id
