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

-- verifying data.

select count(*)from customers;
select count(*)from products;
select count(*) from orders;
select count(*) from order_items;
select count(*) from payments;

-- joins

-- customer orders analysis

-- which orders are placed by customers

select c.customer_name,
       c.city,
       o.order_id,
       o.order_date,
       o.order_status
From customers c
inner join orders o
on c.customer_ID=o.customer_id;

-- product sales analysis

-- finding which products are purchsed by which customers.

SELECT
    c.customer_name,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS total_amount
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
INNER JOIN products p
    ON oi.product_id = p.product_id
WHERE o.order_status = 'Delivered';

-- complete sales report

-- combaining all tables and making report

SELECT
    o.order_id,
    c.customer_name,
    c.city,
    p.product_name,
    p.category,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS sales_amount,
    o.order_date,
    o.order_status,
    pay.payment_method
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
JOIN products p
    ON oi.product_id = p.product_id
LEFT JOIN payments pay
    ON o.order_id = pay.order_id;

-- total revenue

SELECT
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered';


-- total delivared orders

SELECT
COUNT(*) AS total_orders
FROM orders
WHERE order_status = 'Delivered';

-- top 5 selling products

SELECT
    p.product_name,
    SUM(oi.quantity) AS total_quantity
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id, p.product_name
ORDER BY total_quantity DESC
LIMIT 5;

-- city wise revenue


    SELECT
    c.city,
    SUM(oi.quantity * oi.unit_price) AS city_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY c.city
ORDER BY city_revenue DESC;


-- find total no.of customers in each city.
SELECT
    city,
    COUNT(customer_id) AS total_customers
FROM customers
GROUP BY city
ORDER BY total_customers DESC;

-- find the total number of products in each catogory

select count(product_id) AS total_Product,
	   p.category
from products p
group by category;
-- or 

SELECT
    p.category,
    COUNT(p.product_id) AS total_products
FROM products p
GROUP BY p.category;

-- find the total  revenue generated by each  product catogory from  delivared orders.

select  p.category,
       sum(oi.unit_price * oi.quantity) As Total_Revenue
from products p
join order_items oi
on p.product_id =oi.product_id
join orders o
on oi.order_id=o.order_id
where o.order_status ="Delivered"
group by p.category;
       
       
select* from order_items;
select* from orders;
select* from products;
select*from payments;

-- Find customers who placed more than one delivered order

SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders

FROM customers c

JOIN orders o
ON  c.customer_ID = o.customer_ID

WHERE o.order_status ='Delivered'

GROUP BY c.customer_ID,c.customer_name

HAVING count(o.order_id)>1;


-- Find customers who placed more than 1 order, irrespective of order status.

SELECT
    c.customer_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
ON  c.customer_ID = o.customer_ID
GROUP BY c.customer_ID,c.customer_name
HAVING count(o.order_id)>1;

-- Find the total revenue generated in each month from Delivered orders.

select YEAR(o.order_date) as sales_year,
      month(o.order_date)as sales_month,
      sum(oi.quantity * oi.unit_price) as monthly_revenue
from orders o 
join order_items oi
 on  o.order_id= oi.order_id
where o.order_status ='Delivered'
group by year(o.order_date),
        month(o.order_date)
order by sales_year,sales_month;

-- Find the number of orders placed in each month.
select year(o.order_date) as sales_year,
      month(o.order_date) as sales_month,
      count(o.customer_id) as total_orders
from orders o
group by month(o.order_date),
        year(o.order_date)
order by sales_year,sales_month;

-- find the total revenue generated by each payment method.

select sum(p.payment_amount) as total_revenue,
	   p.payment_method
from orders o
join payments p
on p.order_id =o.order_id
where o.order_status ='Delivered'
group by p.payment_method;

-- find the top 5 cusomers based on their total spending on delivered orders. 
select* from customers;
select* from order_items;
select* from orders;
select c.customer_name,
      sum(oi.quantity * oi.unit_price) as total_spending
from customers c
join orders o
on o.customer_id = c.customer_ID
join order_items oi
on o.order_id = oi.order_id
where o.order_status = 'Delivered'
group by c.customer_ID,c.customer_name
order by total_spending desc
limit 5;

-- find the total revenue generated by each city from delivered orders

select c.city,
      sum(oi.quantity * oi.unit_price) as total_revenue
from customers c
join orders o
on o.customer_id = c.customer_ID
join order_items oi
on o.order_id =oi.order_id
where o.order_status = 'Delivered'
group by c.city
order by total_revenue desc;

-- Find the top 5 products based on total quantity sold in delivered orders.
select* from products;
select p.product_name,
     sum(oi.quantity) as total_sold
from products p
join order_items oi
on oi.product_id= p.product_id
join orders o
on o.order_id = oi.order_id
where o.order_status = 'Delivered'
group by p.product_name,p.product_id
order by total_sold desc
limit 5;

-- Find the highest-priced and lowest-priced products from the products table.

select product_name,
       price
from products 
order by price desc
limit 1;

select price,product_name
from products 
order by price asc
limit 1;

-- find the total number of orders in each order status.

select  order_status,count(order_id) as total_orders
from orders
group by order_status;

-- find the total revanue lost due to cancelled  and returned orders.
select o.order_status,
       sum(oi.quantity * oi.unit_price) as total_revenue
from orders o
JOIN order_items oi
on o.order_id =oi.order_id
where o.order_status IN ('cancelled' , 'returned')
group by  o.order_status;

-- find the average order value of delivered orders.(subquery)

select *from orders;
select *from order_items;

SELECT
    o.order_id,
    SUM(oi.quantity * oi.unit_price) AS order_value
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY o.order_id;

-- subquery

SELECT
    AVG(order_value) AS average_order_value
FROM (
    SELECT
        o.order_id,
        SUM(oi.quantity * oi.unit_price) AS order_value
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY o.order_id
) AS order_totals;



-- cte(with) and window function(LAG)
-- Compare each month's revenue with the previous month and find the sales growth percentage.

WITH monthly_sales AS
(
    SELECT
        YEAR(o.order_date) AS sales_year,
        MONTH(o.order_date) AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS monthly_revenue
    FROM orders o
    JOIN order_items oi
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY
        YEAR(o.order_date),
        MONTH(o.order_date)
),

sales_with_previous AS
(
    SELECT
        sales_year,
        sales_month,
        monthly_revenue,
        LAG(monthly_revenue) OVER
        (
            ORDER BY sales_year, sales_month
        ) AS previous_month_revenue
    FROM monthly_sales
)

SELECT
    sales_year,
    sales_month,
    monthly_revenue,
    previous_month_revenue,
    ROUND(
        (monthly_revenue - previous_month_revenue)
        / previous_month_revenue * 100, 2
    ) AS growth_percentage
FROM sales_with_previous
ORDER BY sales_year, sales_month;

-- union all 

SELECT 'customers' AS table_name,
       COUNT(*) AS total_records
FROM customers


UNION ALL

SELECT 'products',
       COUNT(*)
FROM products

UNION ALL

SELECT 'orders',
       COUNT(*)
FROM orders

UNION ALL

SELECT 'order_items',
       COUNT(*)
FROM order_items

UNION ALL

SELECT 'payments',
       COUNT(*)
FROM payments;


SELECT 'customers' AS table_name,
       COUNT(*) AS total_records
FROM customers;

-- removing null values in customer table
SELECT
    SUM(customer_name IS NULL) AS null_names,
    SUM(city IS NULL) AS null_cities,
    SUM(state IS NULL) AS null_states
FROM customers;

-- removing null values in products table

SELECT
    SUM(product_name IS NULL) AS null_product_names,
    SUM(category IS NULL) AS null_categories,
    SUM(price IS NULL) AS null_prices
FROM products;

-- removing null values in orders table

SELECT
    SUM(customer_id IS NULL) AS null_customer_ids,
    SUM(order_date IS NULL) AS null_order_dates,
    SUM(order_status IS NULL) AS null_order_status
FROM orders;

-- removing null values in orders_items table


SELECT
    SUM(item_id IS NULL) AS null_item_ids,
    SUM(order_id IS NULL) AS null_order_ids,
    SUM(product_id IS NULL) AS null_product_ids,
    SUM(quantity IS NULL) AS null_quantities,
    SUM(unit_price IS NULL) AS null_unit_prices
FROM order_items;

-- removing null values im payments table.

SELECT
    SUM(payment_id IS NULL) AS null_payment_ids,
    SUM(order_id IS NULL) AS null_order_ids,
    SUM(payment_method IS NULL) AS null_payment_methods,
    SUM(payment_amount IS NULL) AS null_payment_amounts
FROM payments;

-- removing duplicates in  customers table
SELECT
    customer_name,
    city,
    state,
    COUNT(*) AS duplicate_count
FROM customers
GROUP BY
    customer_name,
    city,
    state
HAVING COUNT(*) > 1;

-- removing duplicates in  product table

SELECT
    product_name,
    category,
    price,
    COUNT(*) AS duplicate_count
FROM products
GROUP BY
    product_name,
    category,
    price
HAVING COUNT(*) > 1;

-- removing duplicates in  order table.

SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- removing duplicates in  order items  table

SELECT
    order_id,
    product_id,
    quantity,
    unit_price,
    COUNT(*) AS duplicate_count
FROM order_items
GROUP BY
    order_id,
    product_id,
    quantity,
    unit_price
HAVING COUNT(*) > 1;

-- removing duplicates in  payments  table

SELECT
    order_id,
    payment_method,
    payment_amount,
    COUNT(*) AS duplicate_count
FROM payments
GROUP BY
    order_id,
    payment_method,
    payment_amount
HAVING COUNT(*) > 1;

-- inavalid data check on orders items table.

SELECT
    item_id,
    order_id,
    product_id,
    quantity,
    unit_price
FROM order_items
WHERE quantity <= 0
   OR unit_price <= 0;
   
   SELECT COUNT(*) AS invalid_records
FROM order_items
WHERE quantity <= 0
   OR unit_price <= 0;
   
 --  invalid data check on product table
 
 SELECT
    product_id,
    product_name,
    price
FROM products
WHERE price <= 0;

-- invalid data check on payments table

SELECT
    p.payment_id,
    p.order_id,
    o.order_status,
    p.payment_method,
    p.payment_amount
FROM payments p
JOIN orders o
    ON p.order_id = o.order_id
WHERE p.payment_amount < 0
   OR (
       p.payment_amount = 0
       AND o.order_status = 'Delivered'
   );
   
-- invalid data check in orders table.
   
   SELECT
    order_id,
    order_status
FROM orders
WHERE order_status NOT IN (
    'Delivered',
    'Cancelled',
    'Returned'
);

-- Delivered orders ki order amount and actual payment amount match avuthunnaya?

SELECT
    o.order_id,
    o.order_status,
    ot.order_total,
    p.payment_amount
FROM orders o

JOIN (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) ot
    ON o.order_id = ot.order_id

LEFT JOIN payments p
    ON o.order_id = p.order_id

WHERE o.order_status = 'Delivered'
AND (
    p.payment_id IS NULL
    OR ot.order_total <> p.payment_amount
);

-- Delivered orders lo highest revenue generate chesina products ni rank cheyyali.(Rank)

WITH product_sales AS
(
SELECT
	p.product_id,
	p.product_name,
	SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi
        ON oi.product_id = p.product_id
JOIN orders o
        ON o.order_id =oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY p.product_id,p.product_name
)
SELECT
    product_name,
    total_revenue,
RANK() OVER (
ORDER BY total_revenue desc
    ) AS revenue_rank
FROM product_sales
ORDER BY revenue_rank, product_name;

-- Find the top 3 product revenue ranks using DENSE_RANK().
with product_sales AS
(
select
    p.product_id,
    p.product_name,
    sum(oi.quantity * oi.unit_price)AS total_revenue
from products p
JOIN order_items oi
on  oi.product_id =p.product_id
join orders o
on o.order_id = oi.order_id
where o.order_status ='Delivered'
group by p.product_id,p.product_name
),
ranked_products as(
select product_name,
total_revenue,
dense_rank() over(
order by total_revenue desc
)as revenue_rank
from product_sales
)
select
product_name,
total_revenue,
revenue_rank
from  ranked_products
where revenue_rank <= 3
order by revenue_rank,product_name;

-- Give a unique sequential number to each product based on total revenue, highest revenue first.

WITH product_sales AS
(
    SELECT
        p.product_id,
        p.product_name,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM products p
    JOIN order_items oi
        ON oi.product_id = p.product_id
    JOIN orders o
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY p.product_id, p.product_name
),

ranked_products AS
(
    SELECT
        product_name,
        total_revenue,
        ROW_NUMBER() OVER (
            ORDER BY total_revenue DESC, product_name ASC
        ) AS revenue_rank
    FROM product_sales
)

SELECT
    product_name,
    total_revenue,
    revenue_rank
FROM ranked_products
WHERE revenue_rank <= 3
ORDER BY revenue_rank;

-- Customers entha spend chesaro calculate cheddam.

SELECT
    c.customer_id,
    c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_spending

FROM customers c

JOIN orders o
    ON c.customer_id = o.customer_id

JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.order_status = 'Delivered'

GROUP BY
    c.customer_id,
    c.customer_name

ORDER BY total_spending DESC;
RANK() OVER (
    ORDER BY total_spending DESC
) AS customer_rank




WITH customer_spending AS
(
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id, c.customer_name
)

SELECT
    customer_id,
    customer_name,
    total_spending,

    RANK() OVER (
        ORDER BY total_spending DESC
    ) AS customer_rank

FROM customer_spending
ORDER BY customer_rank;

-- Display only the top 3 customers based on their total spending.

WITH customer_spending AS
(
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
        ON c.customer_id = o.customer_id
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY c.customer_id, c.customer_name
),

ranked_customers AS
(
    SELECT
        customer_id,
        customer_name,
        total_spending,
        RANK() OVER (
            ORDER BY total_spending DESC
        ) AS customer_rank
    FROM customer_spending
)

SELECT *
FROM ranked_customers
WHERE customer_rank <= 3
ORDER BY customer_rank;

-- partition by

SELECT
    p.category,
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_status = 'Delivered'
GROUP BY
    p.category,
    p.product_id,
    p.product_name
ORDER BY
    p.category,
    total_revenue DESC;
    
    
    
    WITH product_sales AS
(
    SELECT
        p.category,
        p.product_id,
        p.product_name,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM products p
    JOIN order_items oi
        ON p.product_id = oi.product_id
    JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY
        p.category,
        p.product_id,
        p.product_name
)

SELECT
    category,
    product_name,
    total_revenue,

    RANK() OVER (
        PARTITION BY category
        ORDER BY total_revenue DESC
    ) AS category_rank

FROM product_sales
ORDER BY category, category_rank, product_name;

-- Find the highest revenue product in each category

WITH product_sales AS
(
    SELECT
        p.category,
        p.product_id,
        p.product_name,
        SUM(oi.quantity * oi.unit_price) AS total_revenue
    FROM products p
    JOIN order_items oi
        ON p.product_id = oi.product_id
    JOIN orders o
        ON oi.order_id = o.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY
        p.category,
        p.product_id,
        p.product_name
),

ranked_products AS
(
    SELECT
        category,
        product_name,
        total_revenue,
        RANK() OVER (
            PARTITION BY category
            ORDER BY total_revenue DESC
        ) AS category_rank
    FROM product_sales
)

SELECT
    category,
    product_name,
    total_revenue,
    category_rank
FROM ranked_products
WHERE category_rank = 1
ORDER BY category;

-- Find the highest-spending customer in each city based on delivered orders.
-- Find the second highest spending customer in each city.

WITH customer_spending AS
(
    SELECT
        c.city,
        c.customer_id,
        c.customer_name,
        SUM(oi.quantity * oi.unit_price) AS total_spending

    FROM customers c

    JOIN orders o
        ON o.customer_id=c.customer_ID

    JOIN order_items oi
        ON  oi.order_id=o.order_id

    WHERE o.order_status = 'Delivered'

    GROUP BY
        c.customer_ID,c.customer_name
),

ranked_customers AS
(
    SELECT
        city,
        customer_name,
        total_spending,

        RANK() OVER (
            PARTITION BY city
            ORDER BY total_spending desc
        ) AS city_rank

    FROM customer_spending
)

SELECT *
FROM ranked_customers
WHERE city_rank = 2;

-- Find the next month's revenue for each month.(Lead)

WITH monthly_sales AS
(
    SELECT
        YEAR(o.order_date) AS sales_year,
        MONTH(o.order_date) AS sales_month,
        SUM(oi.quantity * oi.unit_price) AS monthly_revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.order_status = 'Delivered'
    GROUP BY
        YEAR(o.order_date),
        MONTH(o.order_date)
)

SELECT
    sales_year,
    sales_month,
    monthly_revenue,

    LEAD(monthly_revenue) OVER (
        ORDER BY sales_year, sales_month
    ) AS next_month_revenue

FROM monthly_sales
ORDER BY sales_year, sales_month;

-- How many orders are Delivered, Cancelled, and Returned?

SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status;

-- Now calculate the percentage of each order status directly using SQL.

SELECT
    order_status,
    COUNT(*) AS total_orders,
    ROUND(
        COUNT(*) * 100.0 / (SELECT COUNT(*) FROM orders),
        2
    ) AS percentage
FROM orders
GROUP BY order_status;

-- How many orders did the business receive in each month?
SELECT
    year(o.order_date) as year_sales,
    Month(o.order_date) as month_sales,
    COUNT(o.order_id) as total_orders
from orders o
GROUP BY 
year(o.order_date),
month(o.order_date)
order by year_sales,
month_sales;

-- AOV

SELECT
    YEAR(o.order_date) AS sales_year,
    MONTH(o.order_date) AS sales_month,
    ROUND(
        SUM(oi.quantity * oi.unit_price)
        / COUNT(DISTINCT o.order_id), 2
    ) AS monthly_aov
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.order_status = 'Delivered'
GROUP BY
    YEAR(o.order_date),
    MONTH(o.order_date)
ORDER BY
    sales_year,
    sales_month;
    
-- How many customers placed more than one order?

SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
HAVING COUNT(order_id) > 1;