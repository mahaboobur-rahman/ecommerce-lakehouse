
--===========dim_date==============
CREATE TABLE olist_gold.dim_date
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/gold/olist/dim_date/'
) AS
SELECT
    CAST(date_format(d, '%Y%m%d') AS integer) AS date_key,
    d                                         AS full_date,
    year(d)                                   AS year,
    quarter(d)                                AS quarter,
    month(d)                                  AS month,
    date_format(d, '%M')                      AS month_name,
    week(d)                                   AS week_of_year,
    day_of_week(d)                            AS day_of_week,   sho
    date_format(d, '%W')                      AS day_name,
    day_of_week(d) IN (6, 7)                  AS is_weekend
FROM (
    SELECT CAST(x AS date) AS d
    FROM UNNEST(sequence(DATE '2016-01-01', DATE '2018-12-31', INTERVAL '1' DAY)) AS t(x)
) AS days;


--=============dim_customers============
CREATE TABLE olist_gold.dim_customer
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/gold/olist/dim_customers'
) AS
SELECT  
    c.customer_id,
    c.customer_unique_id,
    c.customer_zip_code_prefix as zip_code_prefix,
    c.customer_city as city,
    c.customer_state as state,
    g.lat,
    g.lng
FROM olist_silver.customers as c
LEFT JOIN olist_silver.geolocation_zip as g
    on c.customer_zip_code_prefix = g.zip_code_prefix

--=============dim_customers============
CREATE TABLE olist_gold.dim_seller
WITH (
    format = 'PARQUET',
    write_compression = 'SNAPPY',
    external_location = 's3://rahman-ecommerce-lakehouse/gold/olist/dim_seller/'
) AS
SELECT 
    s.seller_id,
    s.seller_zip_code_prefix as zip_code_prefix,
    s.seller_city            as city,
    s.seller_state           as state,
    g.lat,a
    g.lng
FROM olist_silver.sellers as s
LEFT JOIN olist_silver.geolocation_zip as g
    on s.seller_zip_code_prefix = g.zip_code_prefix


--==========dim_product============



    