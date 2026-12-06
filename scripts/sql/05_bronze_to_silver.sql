--==========orders============
--======bronze to silver======
CREATE TABLE olist_silver.orders
WITH(
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/silver/olist/orders/'
)AS
SELECT
    order_id,
    customer_id,
    order_status,
    try_cast(order_purchase_timestamp as timestamp) as order_purchase_timestamp,
    try_cast(order_approved_at as timestamp) as order_approved_at,
    try_cast(order_delivered_carrier_date as timestamp) as order_delivered_carrier_date,
    try_cast(order_delivered_customer_date as timestamp)as order_delivered_customer_date,
    try_cast(order_estimated_delivery_date as timestamp)as order_estimated_delivery_date
FROM olist_bronze.orders


--==========customers============
CREATE TABLE olist_silver.customers
WITH(
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/silver/olist/customers/'
) AS

SELECT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
FROM olist_bronze.customers


--==========order_items============
CREATE TABLE olist_silver.order_items
    WITH (
        format = 'PARQUET',
        write_compression = 'SNAPPY',
        external_location = 's3://rahman-ecommerce-lakehouse/silver/olist/order_items/'
    )AS
    SELECT 
        order_id,
        try_cast(order_item_id as integer)as order_item_id,
        product_id,
        seller_id,
        try_cast(shipping_limit_date as timestamp) as shipping_limit_date,
        try_cast(price as double) as price, 
        try_cast(freight_value as double) as freight_value
    from olist_bronze.order_items


    --==========order_payments=========== 
CREATE TABLE olist_silver.order_payments
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/silver/olist/order_payments/'
) AS

SELECT 
    order_id,
    try_cast(payment_sequential as integer)as payment_sequential,
    payment_type,
    try_cast(payment_installments as integer)as payment_installment,
    try_cast(payment_value as double)as payment_value
FROM olist_bronze.order_payments


    --==========order_reviews=========== 
CREATE TABLE olist_silver.order_reviews
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/silver/olist/order_reviews/'
) AS
SELECT
    review_id,
    order_id,
    TRY_CAST(review_score AS integer)              AS review_score,
    NULLIF(trim(review_comment_title), '')         AS review_comment_title,
    NULLIF(trim(review_comment_message), '')       AS review_comment_message,
    TRY_CAST(review_creation_date AS timestamp)    AS review_creation_date,
    TRY_CAST(review_answer_timestamp AS timestamp) AS review_answer_timestamp
FROM olist_bronze.order_reviews;


    --==========order_reviews=========== 


    
