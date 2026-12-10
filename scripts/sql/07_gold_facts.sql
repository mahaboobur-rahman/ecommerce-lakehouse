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
    

