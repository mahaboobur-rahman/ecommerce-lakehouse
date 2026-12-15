-- ORDERS
CREATE TABLE olist_bronze.orders
WITH (format = 'PARQUET',
      external_location = 's3://rahman-ecommerce-lakehouse/bronze/olist/orders/') AS
SELECT *, "$path" AS _source_file, CAST(current_timestamp AS timestamp) AS _ingested_at
FROM olist_raw.orders;

-- CUSTOMERS
CREATE TABLE olist_bronze.customers
WITH (format = 'PARQUET',
      external_location = 's3://rahman-ecommerce-lakehouse/bronze/olist/customers/') AS
SELECT *, "$path" AS _source_file, CAST(current_timestamp AS timestamp) AS _ingested_at
FROM olist_raw.customers;

-- GEOLOCATION
CREATE TABLE olist_bronze.geolocation
WITH (format = 'PARQUET',
      external_location = 's3://rahman-ecommerce-lakehouse/bronze/olist/geolocation/') AS
SELECT *, "$path" AS _source_file, CAST(current_timestamp AS timestamp) AS _ingested_at
FROM olist_raw.geolocation;

-- ORDER_ITEMS
CREATE TABLE olist_bronze.order_items
WITH (format = 'PARQUET',
      external_location = 's3://rahman-ecommerce-lakehouse/bronze/olist/order_items/') AS
SELECT *, "$path" AS _source_file, CAST(current_timestamp AS timestamp) AS _ingested_at
FROM olist_raw.order_items;

-- ORDER_PAYMENTS
CREATE TABLE olist_bronze.order_payments
WITH (format = 'PARQUET',
      external_location = 's3://rahman-ecommerce-lakehouse/bronze/olist/order_payments/') AS
SELECT *, "$path" AS _source_file, CAST(current_timestamp AS timestamp) AS _ingested_at
FROM olist_raw.order_payments;

-- ORDER_REVIEWS
CREATE TABLE olist_bronze.order_reviews
WITH (format = 'PARQUET',
      external_location = 's3://rahman-ecommerce-lakehouse/bronze/olist/order_reviews/') AS
SELECT *, "$path" AS _source_file, CAST(current_timestamp AS timestamp) AS _ingested_at
FROM olist_raw.order_reviews;

-- PRODUCTS
CREATE TABLE olist_bronze.products
WITH (format = 'PARQUET',
      external_location = 's3://rahman-ecommerce-lakehouse/bronze/olist/products/') AS
SELECT *, "$path" AS _source_file, CAST(current_timestamp AS timestamp) AS _ingested_at
FROM olist_raw.products;

-- SELLERS
CREATE TABLE olist_bronze.sellers
WITH (format = 'PARQUET',
      external_location = 's3://rahman-ecommerce-lakehouse/bronze/olist/sellers/') AS
SELECT *, "$path" AS _source_file, CAST(current_timestamp AS timestamp) AS _ingested_at
FROM olist_raw.sellers;

-- PRODUCT_CATEGORY_NAME_TRANSLATION
CREATE TABLE olist_bronze.product_category_name_translation
WITH (format = 'PARQUET',
      external_location = 's3://rahman-ecommerce-lakehouse/bronze/olist/product_category_name_translation/') AS
SELECT *, "$path" AS _source_file, CAST(current_timestamp AS timestamp) AS _ingested_at
FROM olist_raw.product_category_name_translation;