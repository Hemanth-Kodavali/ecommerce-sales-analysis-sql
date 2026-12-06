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
