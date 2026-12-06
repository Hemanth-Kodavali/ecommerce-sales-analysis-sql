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
-- Review note: The original file had a standalone RANK() fragment here after a completed SELECT.
-- It was excluded from this organized runnable file because it is incomplete SQL.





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
