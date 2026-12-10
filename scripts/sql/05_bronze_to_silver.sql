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
 -- Key: (review_id, order_id). Neither is unique alone.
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



--==========products_category_translation=========== 
--========2 categories missing from the source translation table, added in silver and flagged with is_added.========
CREATE TABLE olist_silver.product_category_name_translation
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/silver/olist/product_category_name_translation/'
) AS
SELECT
    product_category_name,
    product_category_name_english,
    false AS is_added
FROM olist_bronze.product_category_name_translation

UNION ALL

SELECT * FROM (
    VALUES
        ('pc_gamer', 'pc_gamer', true),
        ('portateis_cozinha_e_preparadores_de_alimentos', 'portable_kitchen_and_food_preparers', true)
) AS t (product_category_name, product_category_name_english, is_added);


--=============products============== 
CREATE TABLE olist_silver.products
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/silver/olist/products/'
) AS
SELECT
    product_id,
    NULLIF(trim(product_category_name), '')          AS product_category_name,
    TRY_CAST(product_name_lenght AS integer)         AS product_name_length,
    TRY_CAST(product_description_lenght AS integer)  AS product_description_length,
    TRY_CAST(product_photos_qty AS integer)          AS product_photos_qty,
    TRY_CAST(product_weight_g AS double)             AS product_weight_g,
    TRY_CAST(product_length_cm AS double)            AS product_length_cm,
    TRY_CAST(product_height_cm AS double)            AS product_height_cm,
    TRY_CAST(product_width_cm AS double)             AS product_width_cm
FROM olist_bronze.products;


--=============sellers============== 
CREATE TABLE olist_silver.sellers
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/silver/olist/sellers/'
) AS
SELECT
    seller_id,
    seller_zip_code_prefix,
    seller_city AS seller_city_raw,
    CASE
        WHEN regexp_like(trim(seller_city), '^[0-9]+$')
             OR seller_city LIKE '%@%'                       THEN NULL
        WHEN trim(seller_city) = 'sbc/sp'                    THEN 'sao bernardo do campo'
        WHEN trim(seller_city) = 'sp / sp'                   THEN 'sao paulo'
        WHEN trim(seller_city) = 'são paulo'                 THEN 'sao paulo'
        WHEN trim(seller_city) = 'arraial d''ajuda (porto seguro)' THEN 'arraial d''ajuda'
        ELSE trim(regexp_replace(replace(seller_city, '´', ''''), '\s*[/,].*$', ''))
    END AS seller_city,
    seller_state
FROM olist_bronze.sellers;


--=============geoloation============== 
CREATE TABLE olist_silver.geolocation
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/silver/olist/geolocation/'
) AS
SELECT DISTINCT
    geolocation_zip_code_prefix,
    TRY_CAST(geolocation_lat AS double) AS geolocation_lat,
    TRY_CAST(geolocation_lng AS double) AS geolocation_lng,
    geolocation_city,
    geolocation_state
FROM olist_bronze.geolocation;


--==========zip-level_geolocation==========
CREATE TABLE olist_silver.geolocation_zip
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/silver/olist/geolocation_zip/'
) AS
SELECT
    geolocation_zip_code_prefix AS zip_code_prefix,
    AVG(geolocation_lat)        AS lat,
    AVG(geolocation_lng)        AS lng
FROM olist_silver.geolocation
WHERE geolocation_lat BETWEEN -34 AND 6
  AND geolocation_lng BETWEEN -74 AND -34
GROUP BY 1;

    
