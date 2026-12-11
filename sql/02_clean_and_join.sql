## Query 1: How many rows in each table?
SELECT 'orders' AS table_name, COUNT(*) AS row_count
FROM `loyal-glass-371423-493111.olist.orders`
UNION ALL
SELECT 'customers', COUNT(*)
FROM `loyal-glass-371423-493111.olist.customers`
UNION ALL
SELECT 'reviews', COUNT(*)
FROM `loyal-glass-371423-493111.olist.reviews`;

## Query 2: What order statuses are there?
SELECT order_status, COUNT(*) AS orders
FROM `loyal-glass-371423-493111.olist.orders`
GROUP BY order_status
ORDER BY orders DESC;

## Query 3: Are dates missing for delivered orders?
SELECT
  COUNT(*) AS delivered_orders,
  COUNTIF(order_approved_at IS NULL) AS missing_approved,
  COUNTIF(order_delivered_carrier_date IS NULL) AS missing_carrier_date,
  COUNTIF(order_delivered_customer_date IS NULL) AS missing_delivery_date,
  MIN(order_purchase_timestamp) AS first_order,
  MAX(order_purchase_timestamp) AS last_order
FROM `loyal-glass-371423-493111.olist.orders`
WHERE order_status = 'delivered';

## Query 4: Does every order have exactly one review?
SELECT
  COUNT(*) AS reviews,
  COUNT(DISTINCT order_id) AS orders_with_a_review
FROM `loyal-glass-371423-493111.olist.reviews`;
