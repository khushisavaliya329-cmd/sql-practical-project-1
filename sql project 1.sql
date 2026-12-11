
create database data_digger;

use data_digger;

create table customers (
    cust_id int primary key,
    cust_name varchar(50),
    cust_email varchar(100),
    cust_add varchar(100)
);

create table orders (
    ord_id int primary key,
    cust_id int,
    ord_date date,
    tot_amt decimal(10,2),
    foreign key (cust_id) references customers(cust_id)
    on delete cascade
);

create table products (
    prod_id int primary key,
    prod_name varchar(50),
    price decimal(10,2),
    stock int
);

create table orderdetails (
    ord_det_id int primary key,
    ord_id int,
    prod_id int,
    qty int,
    sub_tot decimal(10,2),
    foreign key (ord_id) references orders(ord_id)
    on delete cascade,
    foreign key (prod_id) references products(prod_id)
    on delete cascade
);


insert into customers values
(1, 'alice', 'alice@gmail.com', 'surat'),
(2, 'john', 'john@gmail.com', 'mumbai'),
(3, 'emma', 'emma@gmail.com', 'ahmedabad'),
(4, 'robert', 'robert@gmail.com', 'vadodara'),
(5, 'sophia', 'sophia@gmail.com', 'rajkot');

select * from customers;


insert into orders values
(101, 1, '2026-12-01', 2500),
(102, 2, '2026-12-03', 1500),
(103, 3, '2026-12-05', 8500),
(104, 4, '2026-12-07', 650),
(105, 5, '2026-12-09', 5250);

select * from orders;


insert into products values
(201, 'keyboard', 750, 20),
(202, 'mouse', 500, 30),
(203, 'monitor', 8500, 10),
(204, 'headphones', 1500, 15),
(205, 'usb drive', 650, 0);

select * from products;


insert into orderdetails values
(1, 101, 201, 2, 1500),
(2, 101, 202, 2, 1000),
(3, 102, 204, 1, 1500),
(4, 103, 203, 1, 8500),
(5, 104, 205, 1, 650),
(6, 105, 201, 3, 2250),
(7, 105, 204, 2, 3000);

select * from orderdetails;


select * from customers;

update customers
set cust_add = 'pune'
where cust_id = 2;

select * from customers
where cust_name = 'alice';

select * from customers
where cust_id = 1 or cust_id = 3;


select * from orders;

select * from orders
where cust_id = 1;

update orders
set tot_amt = 2800
where ord_id = 101;

select * from orders
where ord_date >= curdate() - interval 30 day;

select max(tot_amt) as highest_amt from orders;

select min(tot_amt) as lowest_amt from orders;

select avg(tot_amt) as average_amt from orders;

select * from orders
where tot_amt > 1000 and cust_id = 1;


select * from products;

select * from products
order by price desc;

update products
set price = 800
where prod_id = 201;

select * from products
where price between 500 and 2000;

select max(price) as highest_price from products;

select min(price) as lowest_price from products;

select * from products
where not stock = 0;


select * from orderdetails;

select * from orderdetails
where ord_id = 101;

select sum(sub_tot) as total_revenue
from orderdetails;

select avg(sub_tot) as average_subtotal
from orderdetails;

select prod_id, sum(qty) as total_qty
from orderdetails
group by prod_id
order by total_qty desc
limit 3;

select count(*) as times_sold
from orderdetails
where prod_id = 201;

select prod_id, sum(qty) as total_qty
from orderdetails
group by prod_id
having sum(qty) > 1;


delete from customers
where cust_id = 5;

delete from orders
where ord_id = 104;

delete from products
where stock = 0;

select * from customers;

select * from orders;

select * from products;

select * from orderdetails;
