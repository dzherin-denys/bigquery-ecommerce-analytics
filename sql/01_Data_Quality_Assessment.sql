-- users
SELECT *
FROM bigquery-public-data.thelook_ecommerce.users
LIMIT 100;

SELECT COUNT(*) AS total_rows
FROM bigquery-public-data.thelook_ecommerce.users;

SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT id) AS unique_ids
FROM bigquery-public-data.thelook_ecommerce.users;

SELECT
  id,
  COUNT(*) AS duplicate_count
FROM bigquery-public-data.thelook_ecommerce.users
GROUP BY id
HAVING COUNT(*) > 1;

SELECT
  COUNTIF(id IS NULL) AS id_nulls,
  COUNTIF(first_name IS NULL) AS first_name_nulls,
  COUNTIF(last_name IS NULL) AS last_name_nulls,
  COUNTIF(email IS NULL) AS email_nulls,
  COUNTIF(age IS NULL) AS age_nulls,
  COUNTIF(gender IS NULL) AS gender_nulls,
  COUNTIF(state IS NULL) AS state_nulls,
  COUNTIF(street_address IS NULL) AS street_address_nulls,
  COUNTIF(postal_code IS NULL) AS postal_code_nulls,
  COUNTIF(city IS NULL) AS city_nulls,
  COUNTIF(country IS NULL) AS country_nulls,
  COUNTIF(latitude IS NULL) AS latitude_nulls,
  COUNTIF(longitude IS NULL) AS longitude_nulls,
  COUNTIF(traffic_source IS NULL) AS traffic_source_nulls,
  COUNTIF(created_at IS NULL) AS created_at_nulls
FROM bigquery-public-data.thelook_ecommerce.users;

SELECT
  COUNTIF(TRIM(first_name) = '') AS first_name_empty,
  COUNTIF(TRIM(last_name) = '') AS last_name_empty,
  COUNTIF(TRIM(email) = '') AS email_empty,
  COUNTIF(TRIM(gender) = '') AS gender_empty,
  COUNTIF(TRIM(state) = '') AS state_empty,
  COUNTIF(TRIM(street_address) = '') AS street_address_empty,
  COUNTIF(TRIM(postal_code) = '') AS postal_code_empty,
  COUNTIF(TRIM(city) = '') AS city_empty,
  COUNTIF(TRIM(country) = '') AS country_empty,
  COUNTIF(TRIM(traffic_source) = '') AS traffic_source_empty
FROM bigquery-public-data.thelook_ecommerce.users;

SELECT
  MIN(age) AS min_age,
  MAX(age) AS max_age,
  AVG(age) AS avg_age
FROM bigquery-public-data.thelook_ecommerce.users;

SELECT *
FROM bigquery-public-data.thelook_ecommerce.users
WHERE age < 0
  OR age > 100;

SELECT
  gender,
  COUNT(*) AS users
FROM bigquery-public-data.thelook_ecommerce.users
GROUP BY gender
ORDER BY users DESC;

SELECT
  country,
  COUNT(*) AS users
FROM bigquery-public-data.thelook_ecommerce.users
GROUP BY country
ORDER BY users DESC;

SELECT
  traffic_source,
  COUNT(*) AS users
FROM bigquery-public-data.thelook_ecommerce.users
GROUP BY traffic_source
ORDER BY users DESC;

SELECT
  MIN(created_at) AS first_registration,
  MAX(created_at) AS last_registration
FROM bigquery-public-data.thelook_ecommerce.users;


-- products
SELECT *
FROM bigquery-public-data.thelook_ecommerce.products
LIMIT 100;

SELECT COUNT(*) AS total_rows
FROM bigquery-public-data.thelook_ecommerce.products;

SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT id) AS unique_products
FROM bigquery-public-data.thelook_ecommerce.products;

SELECT
  id,
  COUNT(*) AS duplicate_count
FROM bigquery-public-data.thelook_ecommerce.products
GROUP BY id
HAVING COUNT(*) > 1;

SELECT
  COUNTIF(id IS NULL) AS id_nulls,
  COUNTIF(cost IS NULL) AS cost_nulls,
  COUNTIF(category IS NULL) AS category_nulls,
  COUNTIF(name IS NULL) AS name_nulls,
  COUNTIF(brand IS NULL) AS brand_nulls,
  COUNTIF(retail_price IS NULL) AS retail_price_nulls,
  COUNTIF(department IS NULL) AS department_nulls,
  COUNTIF(sku IS NULL) AS sku_nulls,
  COUNTIF(distribution_center_id IS NULL) AS distribution_center_nulls
FROM bigquery-public-data.thelook_ecommerce.products;

SELECT
  COUNTIF(TRIM(category) = '') AS category_empty,
  COUNTIF(TRIM(name) = '') AS name_empty,
  COUNTIF(TRIM(brand) = '') AS brand_empty,
  COUNTIF(TRIM(department) = '') AS department_empty,
  COUNTIF(TRIM(sku) = '') AS sku_empty
FROM bigquery-public-data.thelook_ecommerce.products;

SELECT
  MIN(cost) AS min_cost,
  MAX(cost) AS max_cost,
  AVG(cost) AS avg_cost,
  MIN(retail_price) AS min_price,
  MAX(retail_price) AS max_price,
  AVG(retail_price) AS avg_price
FROM bigquery-public-data.thelook_ecommerce.products;

SELECT *
FROM bigquery-public-data.thelook_ecommerce.products
WHERE retail_price <= 0;

SELECT *
FROM bigquery-public-data.thelook_ecommerce.products
WHERE cost <= 0;

SELECT *
FROM bigquery-public-data.thelook_ecommerce.products
WHERE retail_price < cost;

SELECT
  category,
  COUNT(*) AS products
FROM bigquery-public-data.thelook_ecommerce.products
GROUP BY category
ORDER BY products DESC;

SELECT
  brand,
  COUNT(*) AS products
FROM bigquery-public-data.thelook_ecommerce.products
GROUP BY brand
ORDER BY products DESC;

SELECT
  department,
  COUNT(*) AS products
FROM bigquery-public-data.thelook_ecommerce.products
GROUP BY department
ORDER BY products DESC;

SELECT
  ROUND(retail_price,-1) AS price_bucket,
  COUNT(*) AS products
FROM bigquery-public-data.thelook_ecommerce.products
GROUP BY price_bucket
ORDER BY price_bucket;


-- orders
SELECT *
FROM bigquery-public-data.thelook_ecommerce.orders
LIMIT 100;

SELECT COUNT(*) AS total_rows
FROM bigquery-public-data.thelook_ecommerce.orders;

SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT order_id) AS unique_orders
FROM bigquery-public-data.thelook_ecommerce.orders;

SELECT
  order_id,
  COUNT(*) AS duplicate_count
FROM bigquery-public-data.thelook_ecommerce.orders
GROUP BY order_id
HAVING COUNT(*) > 1;

-- !!! NULLS returned_at_nulls 113091, shipped_at_nulls 43817, delivered_at_nulls 81649 !!!
SELECT
  COUNTIF(order_id IS NULL) AS order_id_nulls,
  COUNTIF(user_id IS NULL) AS user_id_nulls,
  COUNTIF(status IS NULL) AS status_nulls,
  COUNTIF(gender IS NULL) AS gender_nulls,
  COUNTIF(created_at IS NULL) AS created_at_nulls,
  COUNTIF(returned_at IS NULL) AS returned_at_nulls,
  COUNTIF(shipped_at IS NULL) AS shipped_at_nulls,
  COUNTIF(delivered_at IS NULL) AS delivered_at_nulls,
  COUNTIF(num_of_item IS NULL) AS num_of_item_nulls
FROM bigquery-public-data.thelook_ecommerce.orders;

SELECT
  COUNTIF(TRIM(status) = '') AS status_empty,
  COUNTIF(TRIM(gender) = '') AS gender_empty
FROM bigquery-public-data.thelook_ecommerce.orders;

SELECT
  MIN(num_of_item) AS min_items,
  MAX(num_of_item) AS max_items,
  AVG(num_of_item) AS avg_items
FROM bigquery-public-data.thelook_ecommerce.orders;

SELECT *
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE num_of_item <= 0;

SELECT
  MIN(created_at) AS first_order,
  MAX(created_at) AS last_order
FROM bigquery-public-data.thelook_ecommerce.orders;

SELECT *
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE shipped_at < created_at;

SELECT *
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE delivered_at < created_at;

SELECT *
FROM bigquery-public-data.thelook_ecommerce.orders
WHERE returned_at < created_at;

SELECT
  status,
  COUNT(*) AS orders
FROM bigquery-public-data.thelook_ecommerce.orders
GROUP BY status
ORDER BY orders DESC;

SELECT
  COUNT(*) AS orphan_orders
FROM bigquery-public-data.thelook_ecommerce.orders o
LEFT JOIN bigquery-public-data.thelook_ecommerce.users u
ON o.user_id = u.id
WHERE u.id IS NULL;


-- order_items
SELECT *
FROM bigquery-public-data.thelook_ecommerce.order_items
LIMIT 100;

SELECT COUNT(*) AS total_rows
FROM bigquery-public-data.thelook_ecommerce.order_items;

SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT id) AS unique_ids
FROM bigquery-public-data.thelook_ecommerce.order_items;

SELECT
  id,
  COUNT(*) AS duplicate_count
FROM bigquery-public-data.thelook_ecommerce.order_items
GROUP BY id
HAVING COUNT(*) > 1;

-- !!! NULLS returned_at_nulls 163724, shipped_at_nulls 63299, delivered_at_nulls 118285 !!!
SELECT
  COUNTIF(id IS NULL) AS id_nulls,
  COUNTIF(order_id IS NULL) AS order_id_nulls,
  COUNTIF(user_id IS NULL) AS user_id_nulls,
  COUNTIF(product_id IS NULL) AS product_id_nulls,
  COUNTIF(inventory_item_id IS NULL) AS inventory_item_id_nulls,
  COUNTIF(status IS NULL) AS status_nulls,
  COUNTIF(created_at IS NULL) AS created_at_nulls,
  COUNTIF(shipped_at IS NULL) AS shipped_at_nulls,
  COUNTIF(delivered_at IS NULL) AS delivered_at_nulls,
  COUNTIF(returned_at IS NULL) AS returned_at_nulls,
  COUNTIF(sale_price IS NULL) AS sale_price_nulls
FROM bigquery-public-data.thelook_ecommerce.order_items;

SELECT
  COUNTIF(TRIM(status) = '') AS status_empty
FROM bigquery-public-data.thelook_ecommerce.order_items;

SELECT
  MIN(sale_price) AS min_sale_price,
  MAX(sale_price) AS max_sale_price,
  AVG(sale_price) AS avg_sale_price
FROM bigquery-public-data.thelook_ecommerce.order_items;

SELECT *
FROM bigquery-public-data.thelook_ecommerce.order_items
WHERE sale_price <= 0;

SELECT
  MIN(created_at) AS first_sale,
  MAX(created_at) AS last_sale
FROM bigquery-public-data.thelook_ecommerce.order_items;

-- !!! shipped_at < created_at 36115 !!!
SELECT *
FROM bigquery-public-data.thelook_ecommerce.order_items
WHERE shipped_at < created_at;

-- shipped_at < created_at max_diff_sec 346216
SELECT
  MIN(TIMESTAMP_DIFF(created_at, shipped_at, SECOND)) AS min_diff_sec,
  MAX(TIMESTAMP_DIFF(created_at, shipped_at, SECOND)) AS max_diff_sec,
  AVG(TIMESTAMP_DIFF(created_at, shipped_at, SECOND)) AS avg_diff_sec
FROM bigquery-public-data.thelook_ecommerce.order_items
WHERE shipped_at < created_at;

-- shipped_at < created_at records 0 days - 12370, 1 day - 11972, 2 days - 7852, 3 days - 3919, 4 days - 2
SELECT
  TIMESTAMP_DIFF(created_at, shipped_at, DAY) AS diff_days,
  COUNT(*) AS records
FROM bigquery-public-data.thelook_ecommerce.order_items
WHERE shipped_at < created_at
GROUP BY diff_days
ORDER BY diff_days;

SELECT
  TIMESTAMP_DIFF(oi.created_at, o.created_at, DAY) AS diff_days,
  COUNT(*) AS records
FROM bigquery-public-data.thelook_ecommerce.order_items oi
JOIN bigquery-public-data.thelook_ecommerce.orders o
ON oi.order_id = o.order_id
GROUP BY diff_days
ORDER BY diff_days;

SELECT *
FROM bigquery-public-data.thelook_ecommerce.order_items
WHERE delivered_at < shipped_at;

SELECT *
FROM bigquery-public-data.thelook_ecommerce.order_items
WHERE returned_at < delivered_at;

SELECT
  status,
  COUNT(*) AS items
FROM bigquery-public-data.thelook_ecommerce.order_items
GROUP BY status
ORDER BY items DESC;

SELECT
  COUNT(*) AS missing_orders
FROM bigquery-public-data.thelook_ecommerce.order_items oi
LEFT JOIN bigquery-public-data.thelook_ecommerce.orders o
ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;

SELECT
  COUNT(*) AS missing_products
FROM bigquery-public-data.thelook_ecommerce.order_items oi
LEFT JOIN bigquery-public-data.thelook_ecommerce.products p
ON oi.product_id = p.id
WHERE p.id IS NULL;

SELECT
  COUNT(*) AS missing_users
FROM bigquery-public-data.thelook_ecommerce.order_items oi
LEFT JOIN bigquery-public-data.thelook_ecommerce.users u
ON oi.user_id = u.id
WHERE u.id IS NULL;

SELECT
  COUNT(*) AS missing_inventory
FROM bigquery-public-data.thelook_ecommerce.order_items oi
LEFT JOIN bigquery-public-data.thelook_ecommerce.inventory_items ii
ON oi.inventory_item_id = ii.id
WHERE ii.id IS NULL;

SELECT
  o.order_id,
  o.num_of_item,
  COUNT(oi.id) AS actual_items
FROM bigquery-public-data.thelook_ecommerce.orders o
LEFT JOIN bigquery-public-data.thelook_ecommerce.order_items oi
  ON o.order_id = oi.order_id
GROUP BY o.order_id, o.num_of_item
HAVING o.num_of_item <> COUNT(oi.id);


-- inventory_items
SELECT *
FROM bigquery-public-data.thelook_ecommerce.inventory_items
LIMIT 100; 

SELECT
  COUNT(*) AS total_rows
FROM bigquery-public-data.thelook_ecommerce.inventory_items;

SELECT
  COUNT(*) AS total_rows,
  COUNT(DISTINCT id) AS unique_ids
FROM bigquery-public-data.thelook_ecommerce.inventory_items;

SELECT
  id,
  COUNT(*) AS duplicate_count
FROM bigquery-public-data.thelook_ecommerce.inventory_items
GROUP BY id
HAVING COUNT(*) > 1;

-- !!! NULLS sold_at_nulls 309401 !!!
SELECT
  COUNTIF(id IS NULL) AS id_nulls,
  COUNTIF(product_id IS NULL) AS product_id_nulls,
  COUNTIF(created_at IS NULL) AS created_at_nulls,
  COUNTIF(sold_at IS NULL) AS sold_at_nulls,
  COUNTIF(cost IS NULL) AS cost_nulls,
  COUNTIF(product_category IS NULL) AS product_category_nulls,
  COUNTIF(product_name IS NULL) AS product_name_nulls,
  COUNTIF(product_brand IS NULL) AS product_brand_nulls,
  COUNTIF(product_retail_price IS NULL) AS product_retail_price_nulls,
  COUNTIF(product_department IS NULL) AS product_department_nulls,
  COUNTIF(product_distribution_center_id IS NULL) AS product_distribution_center_nulls
FROM bigquery-public-data.thelook_ecommerce.inventory_items;

-- !!! name_empty 47, brand_empty 404
SELECT
  COUNTIF(TRIM(product_category) = '') AS category_empty,
  COUNTIF(TRIM(product_name) = '') AS name_empty,
  COUNTIF(TRIM(product_brand) = '') AS brand_empty,
  COUNTIF(TRIM(product_department) = '') AS department_empty
FROM bigquery-public-data.thelook_ecommerce.inventory_items;

SELECT
  MIN(cost) AS min_cost,
  MAX(cost) AS max_cost,
  AVG(cost) AS avg_cost
FROM bigquery-public-data.thelook_ecommerce.inventory_items;

SELECT *
FROM bigquery-public-data.thelook_ecommerce.inventory_items
WHERE cost <= 0;

SELECT
  MIN(created_at) AS first_inventory_date,
  MAX(created_at) AS last_inventory_date,
  MIN(sold_at) AS first_sale_date,
  MAX(sold_at) AS last_sale_date
FROM bigquery-public-data.thelook_ecommerce.inventory_items;

SELECT *
FROM bigquery-public-data.thelook_ecommerce.inventory_items
WHERE sold_at < created_at;

SELECT
  product_category,
  COUNT(*) AS items
FROM bigquery-public-data.thelook_ecommerce.inventory_items
GROUP BY product_category
ORDER BY items DESC;

SELECT
  product_brand,
  COUNT(*) AS items
FROM bigquery-public-data.thelook_ecommerce.inventory_items
GROUP BY product_brand
ORDER BY items DESC;

SELECT
  product_department,
  COUNT(*) AS items
FROM bigquery-public-data.thelook_ecommerce.inventory_items
GROUP BY product_department
ORDER BY items DESC;

SELECT
    COUNT(*) AS missing_products
FROM bigquery-public-data.thelook_ecommerce.inventory_items ii
LEFT JOIN bigquery-public-data.thelook_ecommerce.products p
ON ii.product_id = p.id
WHERE p.id IS NULL;

