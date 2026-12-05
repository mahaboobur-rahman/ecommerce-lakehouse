
-- ORDERS
CREATE EXTERNAL TABLE IF NOT EXISTS olist_raw.orders(
    order_id string,
    customer_id string,
    order_status string,
    order_purchase_timestamp string,
    order_approved_at string,
    order_delivered_carrier_date string,
    order_delivered_customer_date string, 
    order_estimated_delivery_date string
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
LOCATION 's3://rahman-ecommerce-lakehouse/raw/olist/orders/'
TBLPROPERTIES ('skip.header.line.count' = '1');


-- CUSTOMERS
CREATE EXTERNAL TABLE IF NOT EXISTS olist_raw.customers (
  customer_id string,
  customer_unique_id string,
  customer_zip_code_prefix string,
  customer_city string,
  customer_state string
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
LOCATION 's3://rahman-ecommerce-lakehouse/raw/olist/customers/'
TBLPROPERTIES ('skip.header.line.count' = '1');


--GEOLOCATION
CREATE EXTERNAL TABLE IF NOT EXISTS olist_raw.geolocation (
  geolocation_zip_code_prefix string,
  geolocation_lat string,
  geolocation_lng string,
  geolocation_city string,
  geolocation_state string
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
LOCATION 's3://rahman-ecommerce-lakehouse/raw/olist/geolocation/'
TBLPROPERTIES ('skip.header.line.count' = '1');


-- ORDER_ITEMS
CREATE EXTERNAL TABLE IF NOT EXISTS olist_raw.order_items (
  order_id string,
  order_item_id string,
  product_id string,
  seller_id string,
  shipping_limit_date string,
  price string,
  freight_value string
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
LOCATION 's3://rahman-ecommerce-lakehouse/raw/olist/order_items/'
TBLPROPERTIES ('skip.header.line.count' = '1');


--ORDER_PAYMENTS
CREATE EXTERNAL TABLE IF NOT EXISTS olist_raw.order_payments (
  order_id string,
  payment_sequential string,
  payment_type string,
  payment_installments string,
  payment_value string
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
LOCATION 's3://rahman-ecommerce-lakehouse/raw/olist/order_payments/'
TBLPROPERTIES ('skip.header.line.count' = '1');


--ORDER_REVIEWS
CREATE EXTERNAL TABLE IF NOT EXISTS olist_raw.order_reviews (
  review_id string,
  order_id string,
  review_score string,
  review_comment_title string,
  review_comment_message string,
  review_creation_date string,
  review_answer_timestamp string
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
LOCATION 's3://rahman-ecommerce-lakehouse/raw/olist/order_reviews/'
TBLPROPERTIES ('skip.header.line.count' = '1');


--PRODUCTS
CREATE EXTERNAL TABLE IF NOT EXISTS olist_raw.products (
  product_id string,
  product_category_name string,
  product_name_lenght string,
  product_description_lenght string,
  product_photos_qty string,
  product_weight_g string,
  product_length_cm string,
  product_height_cm string,
  product_width_cm string
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
LOCATION 's3://rahman-ecommerce-lakehouse/raw/olist/products/'
TBLPROPERTIES ('skip.header.line.count' = '1');


--SELLERS
CREATE EXTERNAL TABLE IF NOT EXISTS olist_raw.sellers (
  seller_id string,
  seller_zip_code_prefix string,
  seller_city string,
  seller_state string
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
LOCATION 's3://rahman-ecommerce-lakehouse/raw/olist/sellers/'
TBLPROPERTIES ('skip.header.line.count' = '1');


--PRODUCT_CATEGORY_NAME_TRANSLATION
CREATE EXTERNAL TABLE IF NOT EXISTS olist_raw.product_category_name_translation (
  product_category_name string,
  product_category_name_english string
)
ROW FORMAT SERDE 'org.apache.hadoop.hive.serde2.OpenCSVSerde'
LOCATION 's3://rahman-ecommerce-lakehouse/raw/olist/product_category_name_translation/'
TBLPROPERTIES ('skip.header.line.count' = '1');


