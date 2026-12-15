--=============fact_orders============
CREATE TABLE olist_gold.fact_orders
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/gold/olist/fact_orders/'
) AS

WITH items AS (
    SELECT order_id,
           COUNT(*)           AS item_count,
           SUM(price)         AS total_price,
           SUM(freight_value) AS total_freight
    FROM olist_silver.order_items
    GROUP BY order_id
),  

pays AS (
    SELECT
        order_id,
        sum(payment_value)    AS payment_total
    FROM olist_silver.order_payments
    GROUP BY order_id
)
    
    SELECT
    o.order_id,
    o.customer_id,
    CAST(date_format(o.order_purchase_timestamp, '%Y%m%d') AS integer)                   as purchase_date_key,
    o.order_status,
    o.order_purchase_timestamp                                                           as purchase_ts,
    o.order_approved_at                                                                  as approved_ts,
    o.order_delivered_carrier_date                                                       as delivered_carrier_ts,
    o.order_delivered_customer_date                                                      as delivered_customer_ts,
    o.order_estimated_delivery_date                                                      as estimated_delivery_ts,
    COALESCE(i.item_count, 0)                                                            as item_count,
    i.total_price,
    i.total_freight,
    p.payment_total,
    DATE_DIFF('day', o.order_purchase_timestamp, o.order_delivered_customer_date)        as delivery_days,
    DATE_DIFF('day', o.order_estimated_delivery_date, o.order_delivered_customer_date)   as delivery_delay_days,
    DATE_DIFF('day', order_estimated_delivery_date, o.order_delivered_customer_date) > 0 as is_late
FROM olist_silver.orders as o
LEFT JOIN items as i on o.order_id = i.order_id
LEFT JOIN pays as p on o.order_id = p.order_id


--=============fact_orders============
CREATE TABLE olist_gold.fact_order_items
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/gold/olist/fact_order_items/'
) AS

SELECT      
    i.order_id,
    i.order_item_id,
    i.product_id,
    i.seller_id,
    o.customer_id,
    CAST(date_format(o.order_purchase_timestamp, '%Y%m%d') AS integer)                   as purchase_date_key,
    i.shipping_limit_date                                                                as shipping_limit_ts,
    CAST(i.price AS decimal(12, 2))                                                      as price,
    CAST(i.freight_value AS decimal(12,2))                                               as freight_value
FROM olist_silver.order_items as i
LEFT JOIN olist_silver.orders as o
    on i.order_id = o.order_id
  

--=============fact_payments============
CREATE TABLE olist_gold.fact_payments
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/gold/olist/fact_payments/'
) AS

SELECT 
    p.order_id,
    p.payment_sequential,
    o.customer_id,
    CAST(date_format(o.order_purchase_timestamp, '%Y%m%d') AS integer)   as purchase_date_key,
    p.payment_type,
    p.payment_installments,
    CAST(p.payment_value AS decimal(12,2))                               as payment_value
FROM olist_silver.order_payments as p
LEFT JOIN olist_silver.orders as o
    on p.order_id = o.order_id


--=============fact_reviews============
CREATE TABLE olist_gold.fact_reviews
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/gold/olist/fact_reviews/'
) AS

SELECT
    r.review_id,
    r.order_id,
    o.customer_id,
    CAST(date_format(r.review_creation_date, '%Y%m%d') AS integer)                as creation_date_key,
    r.review_score,
    r.review_comment_title,
    r.review_comment_message,
    r.review_creation_date                                                        as review_creation_ts,
    r.review_answer_timestamp                                                     as review_answer_ts,
    DATE_DIFF('minute', r.review_creation_date, r.review_answer_timestamp) / 60.0 as response_time_hours
FROM olist_silver.order_reviews as r
LEFT JOIN olist_silver.orders as o
    on r.order_id = o.order_id
