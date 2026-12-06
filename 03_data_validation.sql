-- Record-count checks

-- verifying data.

select count(*)from customers;
select count(*)from products;
select count(*) from orders;
select count(*) from order_items;
select count(*) from payments;

-- Data-quality checks (NULLs, duplicates, invalid values, payment matching)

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
