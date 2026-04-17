-- ============================================
-- CUSTOMER ANALYSIS
-- ============================================

-- 1. Top 10 Customers by Revenue
-- Step 1: Aggregate payments per order
WITH order_payments AS (
    SELECT order_id,
           SUM(payment_value) AS total_payment
    FROM payments
    GROUP BY order_id
)
SELECT c.customer_unique_id,
       SUM(op.total_payment) AS total_revenue
FROM customers c
JOIN orders o 
    ON c.customer_id = o.customer_id
JOIN order_payments op
    ON o.order_id = op.order_id
GROUP BY c.customer_unique_id
ORDER BY total_revenue DESC
LIMIT 10;


-- 2. Repeat vs One-Time Customers
-- Step 1: Count orders per unique customer
WITH orders_count AS (
    SELECT c.customer_unique_id,
           COUNT(o.order_id) AS order_count
    FROM customers c
    JOIN orders o 
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
)
SELECT 
    CASE 
        WHEN order_count = 1 THEN 'one_time'
        ELSE 'repeat'
    END AS customer_type,
    COUNT(*) AS total_customers
FROM orders_count
GROUP BY customer_type;


-- 3. Revenue Contribution of Top 10% Customers
-- Step 1: Aggregate payments per order
WITH order_payments AS (
    SELECT order_id, SUM(payment_value) AS total_payment
    FROM payments
    GROUP BY order_id
),
customer_revenue AS (
    SELECT c.customer_unique_id AS customer_key,
           SUM(op.total_payment) AS total_revenue
    FROM customers c
    JOIN orders o 
        ON c.customer_id = o.customer_id
    JOIN order_payments op
        ON o.order_id = op.order_id
    GROUP BY customer_key
),
ranked_customers AS (
    SELECT customer_key,
           total_revenue,
           SUM(total_revenue) OVER (ORDER BY total_revenue DESC) AS cumulative_revenue,
           SUM(total_revenue) OVER () AS overall_revenue,
           ROW_NUMBER() OVER (ORDER BY total_revenue DESC) AS rn,
           COUNT(*) OVER () AS total_customers
    FROM customer_revenue
)
SELECT 
    MAX(cumulative_revenue * 1.0 / overall_revenue) AS top_10pct_revenue_share
FROM ranked_customers
WHERE rn <= 0.1 * total_customers;