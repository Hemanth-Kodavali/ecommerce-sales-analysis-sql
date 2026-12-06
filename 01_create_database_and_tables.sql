-- creating tables
create database ecommerce_project;
create table customers (
customer_ID INT primary Key,
customer_name varchar(100),
city varchar(50),
state varchar(50));

select * from customers;

create table products(
product_id int primary key,
product_name varchar(100),
category varchar(50),
price decimal(10,2));

select * from products;

create table orders(
order_id int primary key,
customer_id INT,
order_date date,
order_status varchar(30),
foreign key(customer_id)
references customers(customer_id));

select * from orders;

CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
);

CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    payment_method VARCHAR(50),
    payment_amount DECIMAL(10,2),
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id)
);

show tables;
