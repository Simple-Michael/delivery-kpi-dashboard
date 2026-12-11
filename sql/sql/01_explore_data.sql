-- 01_explore_data.sql
-- First look at the Olist data before cleaning

-- 1. Number of rows in each table
SELECT 'orders' AS table_name, COUNT(*) AS row_count
FROM `loyal-glass-371423-493111.olist.orders`
UNION ALL
SELECT 'customers', COUNT(*)
FROM `loyal-glass-371423-493111.olist.customers`
UNION ALL
SELECT 'reviews', COUNT(*)
FROM `loyal-glass-371423-493111.olist.reviews`;

-- 2. Orders by status
SELECT order_status, COUNT(*) AS orders
FROM `loyal-glass-371423-493111.olist.orders`
GROUP BY order_status
ORDER BY orders DESC;

-- 3. Missing dates and date range for delivered orders
SELECT
  COUNT(*) AS delivered_orders,
  COUNTIF(order_approved_at IS NULL) AS missing_approved,
  COUNTIF(order_delivered_carrier_date IS NULL) AS missing_carrier_date,
  COUNTIF(order_delivered_customer_date IS NULL) AS missing_delivery_date,
  MIN(order_purchase_timestamp) AS first_order,
  MAX(order_purchase_timestamp) AS last_order
FROM `loyal-glass-371423-493111.olist.orders`
WHERE order_status = 'delivered';

-- 4. Do some orders have more than one review?
SELECT
  COUNT(*) AS reviews,
  COUNT(DISTINCT order_id) AS orders_with_a_review
FROM `loyal-glass-371423-493111.olist.reviews`;
