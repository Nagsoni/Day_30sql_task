create table customer(
customer_id serial primary key,
first_name varchar,
last_name varchar,
address_id int
);

select * from customer

insert into customer(first_name, last_name, address_id)
values('Mary','Smith',5),
('Sneha','Naganwar',6),
('Manoj','Reddy',7),
('Shubam','Naidu',8),
('Mona','Reddy',9);

create table paymentmode(
customer_id int primary key,
amount int,
mode varchar,
payment_date date
);

select * from paymentmode

insert into paymentmode(customer_id, amount, mode, payment_date)
values(1,60,'cash','2020-09-24');

insert into paymentmode(customer_id, amount, mode, payment_date)
values
(2,30,'Creditcard','2024-04-27'),
(3,90,'creditcard','2020-07-08'),
(4,50,'Debicard','2022-02-12'),
(5,40,'UPI Payment','2020-03-19');


---inner join
select c.customer_id,c. first_name, c.last_name, c.address_id,p.customer_id from customer c
inner join paymentmode p
on c.customer_id = p.customer_id

----left join
select c.customer_id,c. first_name, c.last_name, c.address_id,p.customer_id from customer c
left join paymentmode p
on c.customer_id = p.customer_id

---right join
select * from customer c 
right join paymentmode p
on c.customer_id = p. customer_id

---full join
select * from customer c 
full join paymentmode p
on c.customer_id = p. customer_id
