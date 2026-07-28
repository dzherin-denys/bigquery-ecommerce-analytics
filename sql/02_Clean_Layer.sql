-- users + age_group
CREATE OR REPLACE TABLE erudite-mote-501010-r2.thelook_analytics.users_clean AS
SELECT
id,
age,
CASE
  WHEN age < 18 THEN 'Under 18'
  WHEN age BETWEEN 18 AND 24 THEN '18-24'
  WHEN age BETWEEN 25 AND 34 THEN '25-34'
  WHEN age BETWEEN 35 AND 44 THEN '35-44'
  WHEN age BETWEEN 45 AND 54 THEN '45-54'
  ELSE '55+'
END AS age_group,
CASE
  WHEN age < 18 THEN 1
  WHEN age BETWEEN 18 AND 24 THEN 2
  WHEN age BETWEEN 25 AND 34 THEN 3
  WHEN age BETWEEN 35 AND 44 THEN 4
  WHEN age BETWEEN 45 AND 54 THEN 5
  ELSE 6
END AS age_group_sort,
gender,
city,
state,
country,
traffic_source,
created_at
FROM bigquery-public-data.thelook_ecommerce.users;

-- products (Null = Unknown)
CREATE OR REPLACE TABLE erudite-mote-501010-r2.thelook_analytics.products_clean AS
SELECT
  id,
  cost,
  category,
  IFNULL(name, 'Unknown Product') AS name,
  IFNULL(brand, 'Unknown Brand') AS brand,
  retail_price
FROM bigquery-public-data.thelook_ecommerce.products;

SELECT
  COUNTIF(name IS NULL) AS null_name,
  COUNTIF(brand IS NULL) AS null_brand,
  COUNTIF(name = 'Unknown Product') AS unknown_product,
  COUNTIF(brand = 'Unknown Brand') AS unknown_brand
FROM erudite-mote-501010-r2.thelook_analytics.products_clean;

-- orders
CREATE OR REPLACE TABLE erudite-mote-501010-r2.thelook_analytics.orders_clean AS
SELECT
  order_id,
  user_id,
  status,
  created_at,
  shipped_at,
  delivered_at,
  returned_at,
  num_of_item
FROM bigquery-public-data.thelook_ecommerce.orders;

-- order items
CREATE OR REPLACE TABLE erudite-mote-501010-r2.thelook_analytics.order_items_clean AS
SELECT
  id,
  order_id,
  user_id,
  product_id,
  inventory_item_id,
  status,
  created_at,
  shipped_at,
  delivered_at,
  returned_at,
  sale_price
FROM bigquery-public-data.thelook_ecommerce.order_items;

-- inventory items
CREATE OR REPLACE TABLE erudite-mote-501010-r2.thelook_analytics.inventory_items_clean AS
SELECT
  id,
  product_id,
  created_at,
  sold_at,
  cost
FROM bigquery-public-data.thelook_ecommerce.inventory_items;