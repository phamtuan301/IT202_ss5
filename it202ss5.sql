create database session5;
use session5;
create table products (
	product_id int primary key,
    product_name varchar(255) not null,
    price decimal(10,2) not null,
    stock int not null check(stock >= 0),
    status enum('active','inactive') default 'active'
);
insert into products 
values (1,'Ban chai',25000,100,'inactive'),
(2,'TV',25000000,190,'active'),
(3,'May giat',2500000,110,'active'),
(4,'Dien thoai',5000000,150,'active'),
(5,'Bep tu',10000000,10,'inactive'),
(6,'Tu lanh',10000000,105,'inactive');

select * from products;
select * from products
where status = 'active';
select * from products
where price > 1000000;
select * from products
where status = 'active'
order by price asc;


create table customers (
	customer_id int primary key,
    full_name varchar(255) not null,
    email varchar(255) not null unique,
    city varchar(255) not null,
    status enum('active' , 'inactive')
);
insert into customers 
values (1,'Nguyen Van A', 'nguyenvana@gmail.com','Ho Chi Minh', 'active'),
(2,'Dang Van B', 'dangvanb@gmail.com','Ho Chi Minh', 'inactive'),
(3,'Tran Thi C', 'tranthic@gmail.com','Ha Noi', 'active'),
(4,'Pham Minh Tuan', 'tuan@gmail.com','Ha Noi', 'active'),
(5,'Nguyen Thi Linh', 'linh@gmail.com','Ha Noi', 'inactive'),
(6,'Tran Thanh Binh', 'binh@gmail.com','Da Nang', 'active'),
(7,'Nguyen Thai Hoang', 'hoang@gmail.com','Nam Dinh', 'active'),
(8,'Tran Quang Tung', 'tung@gmail.com','Ninh Binh', 'active'),
(9,'Nguyen Van E', 'nguyenvane@gmail.com','Ho Chi Minh', 'active'),
(10,'Nguyen Van F', 'nguyenvanf@gmail.com','Ho Chi Minh', 'active');

select * from customers;
select * from customers
where city = 'Ho Chi Minh';
select * from customers 
where city = 'Ha Noi' and status = 'active';
select * from customers
order by
TRIM(SUBSTRING_INDEX(full_name, ' ', -1)) ASC,
    full_name ASC;

create table orders (
	order_id int primary key,
    customer_id int not null,
	total_amount decimal(10,2) not null,
    order_date datetime default current_timestamp,
    status enum('completed','pending','cancelled')
);

insert into orders(order_id,customer_id,total_amount,status)
values (1,1,10000000,'pending'),
(2,1,19900000,'completed'),
(3,1,1000000,'cancelled'),
(4,2,11000000,'completed'),
(5,2,1500000,'completed'),
(6,2,100000,'completed'),
(7,3,9000000,'completed'),
(8,3,70000000,'pending'),
(9,3,20000000,'pending'),
(10,3,1000000,'completed');



select * from orders 
where status = 'completed';
select * from orders 
where total_amount > 5000000;
select * from orders 
order by order_date desc
limit 5;
select * from orders 
where status = 'completed'
order by total_amount desc;

alter table products 
add column sold_quantity int check(sold_quantity >= 0);
insert into products (product_id,product_name,price,stock,status,sold_quantity)
values (7,'Muoi an',5000,100,'inactive',3000),
(8,'Kem danh rang',30000,19000,'active',4000),
(9,'Nuoc rua bat',100000,110,'active',2000),
(10,'Chan',500000,150,'active',900),
(11,'Tai nghe',4000000,10,'inactive',190),
(12,'Tu lanh 1',10000000,105,'inactive',200),
(13,'Ban chai1',25000,100,'inactive',210),
(14,'TV1',25000000,190,'active',300),
(15,'May giat1',2500000,110,'active',40),
(16,'Dien thoai1',5000000,150,'active',50),
(17,'Bep tu1',10000000,10,'inactive',60),
(18,'Tu lanh1',10000000,105,'inactive',70);


select * from products 
order by sold_quantity desc
limit 10;
select * from products 
order by sold_quantity desc
limit 5 offset 10;
select * from products 
where price < 2000000
order by sold_quantity desc;

(
select *,1 as page_number
from orders 
where status <> 'cancelled'
order by order_date desc
limit 5
)
union all
(
select *,2 as page_number
from orders 
where status <> 'cancelled'
order by order_date desc
limit 5 offset 5
)
union all
(
select *,3 as page_number 
from orders 
where status <> 'cancelled'
order by order_date desc
limit 5 offset 10
);
select * from products 
where status = 'active' and (price between 1000000 and 3000000)
order by price asc
limit 10;
select * from products 
where status = 'active' and (price between 1000000 and 3000000)
order by price asc
limit 10 offset 10;
