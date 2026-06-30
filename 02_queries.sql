-- =========================================
-- SQL Case Study: Query Examples
-- Author: Vaishnavi Kelkar
-- =========================================

-- 1. JOIN: Total revenue per order
SELECT
    o.order_id,
    c.customer_name,
    SUM(oi.quantity * p.price) AS order_total
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.order_id, c.customer_name
ORDER BY order_total DESC;

-- 2. AGGREGATION: Total revenue and orders per city
SELECT
    c.city,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.quantity * p.price) AS total_revenue
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.city
ORDER BY total_revenue DESC;

-- 3. AGGREGATION: Best-selling product by quantity
SELECT
    p.product_name,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * p.price) AS total_revenue
FROM order_items oi
JOIN products p ON oi.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_units_sold DESC;

-- 4. WINDOW FUNCTION: Rank customers by total spend
SELECT
    c.customer_name,
    SUM(oi.quantity * p.price) AS total_spend,
    RANK() OVER (ORDER BY SUM(oi.quantity * p.price) DESC) AS spend_rank
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY c.customer_name;

-- 5. WINDOW FUNCTION: Running total of revenue by order date
SELECT
    o.order_date,
    SUM(oi.quantity * p.price) AS daily_revenue,
    SUM(SUM(oi.quantity * p.price)) OVER (ORDER BY o.order_date) AS running_total_revenue
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
GROUP BY o.order_date
ORDER BY o.order_date;

-- 6. SUBQUERY: Customers who spent more than the average customer
SELECT customer_name, total_spend
FROM (
    SELECT
        c.customer_name,
        SUM(oi.quantity * p.price) AS total_spend
    FROM customers c
    JOIN orders o ON c.customer_id = o.customer_id
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    GROUP BY c.customer_name
) AS customer_totals
WHERE total_spend > (
    SELECT AVG(total_spend) FROM (
        SELECT SUM(oi2.quantity * p2.price) AS total_spend
        FROM orders o2
        JOIN order_items oi2 ON o2.order_id = oi2.order_id
        JOIN products p2 ON oi2.product_id = p2.product_id
        GROUP BY o2.customer_id
    ) AS avg_calc
);
