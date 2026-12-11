SELECT
  COUNT(*) AS orders,
  COUNTIF(is_late) AS late_orders,
  COUNTIF(review_score IS NULL) AS orders_without_review,
  MIN(handling_days) AS min_handling,
  MIN(transit_days) AS min_transit,
  MAX(delivery_days) AS max_delivery
FROM `loyal-glass-371423-493111.olist.delivered_orders`;
