-- 1. Total Revenue
SELECT
  ROUND(SUM(sale_price), 2) AS total_revenue
FROM erudite-mote-501010-r2.thelook_analytics.order_items_clean;

-- 2. Total Orders
SELECT
  COUNT(DISTINCT order_id) AS total_orders
FROM erudite-mote-501010-r2.thelook_analytics.orders_clean;

-- 3. Total Customers
SELECT
  COUNT(DISTINCT user_id) AS total_customers
FROM erudite-mote-501010-r2.thelook_analytics.orders_clean;

-- 4. Average Order Value
SELECT
  ROUND(
    SUM(sale_price) /
    COUNT(DISTINCT order_id),
    2
  ) AS average_order_value
FROM erudite-mote-501010-r2.thelook_analytics.order_items_clean;

-- 5. Average Items per Order
SELECT
  ROUND(AVG(num_of_item), 2) AS average_items_per_order
FROM erudite-mote-501010-r2.thelook_analytics.orders_clean;

-- 6. Average Selling Price
SELECT
  ROUND(AVG(sale_price), 2) AS average_selling_price
FROM erudite-mote-501010-r2.thelook_analytics.order_items_clean;

-- 7. Total Profit
SELECT
  ROUND(
    SUM(oi.sale_price - p.cost),
    2
  ) AS total_profit
FROM erudite-mote-501010-r2.thelook_analytics.order_items_clean oi
JOIN erudite-mote-501010-r2.thelook_analytics.products_clean p
ON oi.product_id = p.id;

-- 8. Profit Margin
SELECT
  ROUND(
    SUM(oi.sale_price - p.cost)
    /
    SUM(oi.sale_price)
    *100
  ,2) AS profit_margin_percent
FROM erudite-mote-501010-r2.thelook_analytics.order_items_clean oi
JOIN erudite-mote-501010-r2.thelook_analytics.products_clean p
ON oi.product_id = p.id;

-- 9. Return Rate
SELECT
  ROUND(
    COUNTIF(returned_at IS NOT NULL)
    * 100.0
    / COUNT(*)
  ,2) AS return_rate_percent
FROM erudite-mote-501010-r2.thelook_analytics.order_items_clean;

-- 10. Average Delivery Time
SELECT
  ROUND(
    AVG(
      DATE_DIFF(
        DATE(delivered_at),
        DATE(shipped_at),
        DAY
      )
    )
  ,2) AS average_delivery_days
FROM erudite-mote-501010-r2.thelook_analytics.orders_clean
WHERE delivered_at IS NOT NULL
AND shipped_at IS NOT NULL;

-- 11. Average Shipping Time
SELECT
  ROUND(
    AVG(
      DATE_DIFF(
        DATE(shipped_at),
        DATE(created_at),
        DAY
      )
    )
  ,2) AS average_shipping_days
FROM erudite-mote-501010-r2.thelook_analytics.orders_clean
WHERE shipped_at IS NOT NULL;

-- 12. Order Status Distribution
SELECT
  status,
  COUNT(*) AS total_orders
FROM erudite-mote-501010-r2.thelook_analytics.orders_clean
GROUP BY status
ORDER BY total_orders DESC;