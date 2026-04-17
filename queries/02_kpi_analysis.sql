-- ============================================
-- KPI ANALYSIS
-- ============================================

-- 1. Total Revenue (from payments table)
SELECT SUM(payment_value) AS total_revenue
FROM payments;


-- 2. Total Number of Orders
SELECT COUNT(*) AS total_orders
FROM orders;


-- 3. Average Order Value (AOV)
-- Step 1: Aggregate payment per order
WITH order_payments AS (
    SELECT order_id,
           SUM(payment_value) AS total_payment
    FROM payments
    GROUP BY order_id
)
SELECT AVG(total_payment) AS avg_order_value
FROM order_payments;


-- 4. Monthly Revenue Trend
-- Step 1: Aggregate payments per order
WITH order_payments AS (
    SELECT order_id,
           SUM(payment_value) AS total_payment
    FROM payments
    GROUP BY order_id
)
SELECT DATE_TRUNC('month', o.order_purchase_timestamp) AS year_month,
       SUM(op.total_payment) AS total_revenue
FROM orders o
JOIN order_payments op
    ON o.order_id = op.order_id
GROUP BY year_month
ORDER BY year_month;