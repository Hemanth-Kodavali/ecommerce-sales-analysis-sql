-- inseting data

insert into customers
values (1,'Rahul',"hyderabad","Telangana"),
(2,'Priya',"vijayawada","Andhra Pradesh"),
(3,'suresh',"guntur","Andhra Pradesh"),
(4,'Anjali',"Chennai","Tamil Nadu"),
(5,'Kiran','Bangalore','Karnataka'),
(6,'Divya','Hyderabad','Telangana'),
(7,'Arjun','Mumbai','Maharashtra'),
(8,'Sneha','Vizag','Andhra Pradesh'),
(9,'Ravi','Pune','Maharashtra'),
(10,'Pooja','Bangalore','Karnataka');
select* from customers;

INSERT INTO products VALUES
(1,'Smartphone','Electronics',15000),
(2,'Laptop','Electronics',45000),
(3,'Headphones','Electronics',2500),
(4,'Office Chair','Furniture',8000),
(5,'Desk Lamp','Home',1200),
(6,'Water Bottle','Accessories',500),
(7,'Backpack','Accessories',1800),
(8,'Keyboard','Electronics',1500),
(9,'Running Shoes','Fashion',3000),
(10,'T-Shirt','Fashion',700);

select* from products;

INSERT INTO orders VALUES
(1001,1,'2026-01-05','Delivered'),
(1002,2,'2026-01-12','Delivered'),
(1003,3,'2026-01-20','Delivered'),
(1004,1,'2026-02-03','Delivered'),
(1005,4,'2026-02-10','Cancelled'),
(1006,5,'2026-02-15','Delivered'),
(1007,6,'2026-03-02','Delivered'),
(1008,2,'2026-03-08','Delivered'),
(1009,7,'2026-03-18','Delivered'),
(1010,8,'2026-04-04','Delivered'),
(1011,3,'2026-04-12','Delivered'),
(1012,9,'2026-04-20','Returned'),
(1013,10,'2026-05-01','Delivered'),
(1014,4,'2026-05-15','Delivered'),
(1015,5,'2026-05-22','Delivered');

select* from orders;

INSERT INTO order_items VALUES
(1,1001,1,1,15000),
(2,1001,6,2,500),
(3,1002,2,1,45000),
(4,1002,8,1,1500),
(5,1003,4,2,8000),
(6,1004,3,1,2500),
(7,1004,7,1,1800),
(8,1005,5,1,1200),
(9,1006,6,3,500),
(10,1006,9,1,3000),
(11,1007,10,2,700),
(12,1008,1,1,15000),
(13,1008,4,1,8000),
(14,1009,8,2,1500),
(15,1010,3,1,2500),
(16,1011,5,2,1200),
(17,1011,7,1,1800),
(18,1012,2,1,45000),
(19,1013,9,2,3000),
(20,1013,6,1,500),
(21,1014,10,1,700),
(22,1014,8,1,1500),
(23,1015,1,1,15000),
(24,1015,5,1,1200);

select* from order_items;

INSERT INTO payments VALUES
(1,1001,'UPI',16000),
(2,1002,'Credit Card',46500),
(3,1003,'Debit Card',16000),
(4,1004,'UPI',4300),
(5,1005,'UPI',0),
(6,1006,'Cash',4500),
(7,1007,'UPI',1400),
(8,1008,'Credit Card',23000),
(9,1009,'UPI',3000),
(10,1010,'Debit Card',2500),
(11,1011,'UPI',4200),
(12,1012,'Credit Card',0),
(13,1013,'UPI',6500),
(14,1014,'Cash',2200),
(15,1015,'Credit Card',16200);

select*from payments;
