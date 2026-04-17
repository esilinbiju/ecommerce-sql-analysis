-- ============================================
-- DELIVERY / OPERATIONS ANALYSIS
-- ============================================

-- 1. Average Delivery Time (in days)
SELECT AVG(
    EXTRACT(EPOCH FROM (order_delivered_customer_date - order_purchase_timestamp)) / 86400
) AS avg_delivery_days
FROM orders
WHERE order_purchase_timestamp IS NOT NULL
  AND order_delivered_customer_date IS NOT NULL;


-- 2. Average Estimated Delivery Time (in days)
SELECT AVG(
    EXTRACT(EPOCH FROM (order_estimated_delivery_date - order_purchase_timestamp)) / 86400
) AS avg_estimated_delivery_days
FROM orders
WHERE order_purchase_timestamp IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;


-- 3. Delivery Performance (Actual vs Estimated)
SELECT 
    AVG(
        EXTRACT(EPOCH FROM (order_estimated_delivery_date - order_delivered_customer_date)) / 86400
    ) AS avg_days_early
FROM orders
WHERE order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL;


-- 4. Late Deliveries Count
SELECT COUNT(*) AS late_deliveries
FROM orders
WHERE order_delivered_customer_date > order_estimated_delivery_date;


-- 5. On-Time / Early Deliveries Count
SELECT COUNT(*) AS ontime_or_early_deliveries
FROM orders
WHERE order_delivered_customer_date <= order_estimated_delivery_date;