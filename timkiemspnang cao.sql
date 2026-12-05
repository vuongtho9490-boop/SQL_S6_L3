create database SanPhamNangCao;
use SanPhamNangCao;
create table products(
id int primary key auto_increment,
name varchar (200) not null,
category varchar (100),
price double
);
insert into products(name,category,price)
values 
      ('quan','thoi trang',10000),
      ('ao','thoi trang',150000),
      ('sach','hoc tap',50000);
      
select * from products
where price between 50000 and 150000;
select*from products
where name like'%N%';
select category, avg(price) as gia_trung_binh
from products 
group by category;
select * from products
where price > (select avg(price) from products);
select * from products
where( category,price ) in (select category,min(price) 
from products
group by category
);
      

