create database perfume_store;
use perfume_store;
create table customers(
Customer_ID int auto_increment primary key,
Name varchar(50),
Phone_Number varchar(50),
Email Varchar(50),
Address varchar(100),
City varchar(50),
Created_at timestamp default current_timestamp);
create table perfumes (
Perfume_ID int auto_increment primary key,
Perfume_name varchar(50) not null,
Brand varchar(50),
Category varchar(50),
Size_ml int,
Price decimal(10,2) not null,
Stock_Quantity int default(0));
create table orders(
Order_ID int auto_increment primary key,
Customer_ID int,
Order_date timestamp default current_timestamp,
Status enum ('pending', 'shipped', 'Delivered', 'Cancelled') default 'pending',
Total_Amount decimal(10,2) not null,
foreign key(Customer_ID) references customers(Customer_ID));
create table Order_Items (
Order_Item_ID int auto_increment primary key, 
Order_ID int not null ,
Perfume_ID int not null,
Quantity int not null,
Unit_Price decimal(10,2),
foreign key(Order_ID) references orders(Order_ID),
foreign key(Perfume_ID) references Perfumes(Perfume_ID));
insert into customers
(Name,Phone_Number,Email,Address,city)
values
('Abdul Rafay','0321-1235894','arke120@gmail.com','DHA','Karachi'),
('Zaid Khan', '0344-5500042','Zai8800@gmail.com','Defence','Lahore'),
('Ali', '0344-3227341','mqoi8800@gmail.com','Dence','Islamabad'),
('Maham', '0344-8855698','Maha8800@gmail.com','Defence','Lahore'),
('Joe', '0344-3498841','joe550@gmail.com','LA','Chicago');
Select*from customers;
insert into Perfumes
(perfume_name,Brand,Category,Size_ml,Price,Stock_Quantity)
values
('Sauvage', 'Dior', 'Men', 100, 18500.00, 20),
('Bleu de Chanel', 'Chanel', 'Men', 100, 21000.00, 15),
('Black Opium', 'YSL', 'Women', 50, 14500.00, 25),
('Good Girl', 'Carolina Herrera', 'Women', 80, 16000.00, 18),
('Eros', 'Versace', 'Men', 100, 12500.00, 30),
('Daisy', 'Marc Jacobs', 'Women', 50, 11000.00, 22),
('CK One', 'Calvin Klein', 'Unisex', 100, 7500.00, 40);
select*from perfumes;
insert into orders
(Customer_ID,Total_Amount)
values
(1, 37000.00),
(2, 22000.00),
(3, 12500.00),
(4, 99000.00),
(5, 75000.00);
select*from orders;
insert into Order_Items
(Order_ID,Perfume_ID,Quantity,Unit_Price)
values
(1, 1, 2, 18500.00),
(2, 3, 1, 14500.00),
(2, 7, 1, 7500.00),
(3, 5, 1, 12500.00),
(4, 2, 4, 21000.00),
(4, 7, 2, 7500.00),
(5, 5, 6, 12500.00);
select*from order_Items;
select  order_ID, name, Total_Amount from orders join customers on customers.Customer_Id=orders.Customer_ID;
SELECT orders.Order_ID,
       orders.Total_Amount,
       SUM(Order_Items.Quantity * Order_Items.Unit_Price) AS Actual_Total
FROM orders
LEFT JOIN Order_Items
       ON orders.Order_ID = Order_Items.Order_ID
GROUP BY orders.Order_ID, orders.Total_Amount
ORDER BY orders.Order_ID;
create view Final_Receipt as 
select Name, Perfume_Name, Quantity, Unit_Price, Status,
(Quantity*Unit_Price) as Total_BILL
from Customers inner join Orders on Customers.Customer_ID=Orders.Customer_ID inner join order_Items on Orders.Order_ID=order_Items.Order_Id INNER JOIN Perfumes on order_Items.Perfume_ID=Perfumes.Perfume_ID;
select * from Final_Receipt;
 



  


