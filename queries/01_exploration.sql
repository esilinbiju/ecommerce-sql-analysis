-- ============================================
-- DATA EXPLORATION
-- ============================================

-- Total number of orders
SELECT COUNT(*) AS total_orders
FROM orders;

-- Total number of customers (order-level IDs)
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM orders;

-- Total number of unique customers (actual users)
SELECT COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers;

-- Date range of orders
SELECT 
    MIN(order_purchase_timestamp) AS first_order_date,
    MAX(order_purchase_timestamp) AS last_order_date
FROM orders;

-- Order status distribution
SELECT order_status, COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- Orders per customer (to understand repeat behavior)
SELECT 
	c.customer_unique_id AS customer_key,
	COUNT(o.order_id) AS order_count
FROM orders o 
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY customer_key
ORDER BY order_count DESC
LIMIT 10;