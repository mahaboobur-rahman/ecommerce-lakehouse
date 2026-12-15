--==============vw_monthly_sales===============
CREATE OR REPLACE VIEW olist_gold.vw_monthly_sales AS

SELECT  
    date_trunc('month', d.full_date)        AS month_start,
    d.year,
    d.month,
    COUNT(DISTINCT(i.order_id))              AS orders,
    COUNT(*)                                 AS items_sold,
    SUM(i.price)                             AS revenue,
    SUM(i.freight_value)                     AS freight,
    ROUND(CAST(SUM(i.price) AS DOUBLE)
        / COUNT(DISTINCT i.order_id),2)      AS avg_order_value 
FROM olist_gold.fact_order_items AS i
JOIN olist_gold.fact_orders      AS o ON i.order_id = o.order_id
JOIN olist_gold.dim_date         AS d ON i.purchase_date_key = d.date_key
WHERE o.order_status NOT IN ('canceled', 'unavailable')
GROUP BY 1, 2, 3



--==============vw_category_performance===============
CREATE OR REPLACE VIEW olist_gold.vw_category_performance AS
SELECT
    p.category_english                                   AS category,
    COUNT(DISTINCT i.order_id)                           AS orders,
    COUNT(*)                                             AS items_sold,
    SUM(i.price)                                         AS revenue,
    ROUND(CAST(SUM(i.price) AS double) / COUNT(*), 2)    AS avg_item_price,
    ROUND(CAST(SUM(i.price) AS double) 
        / COUNT(DISTINCT i.order_id), 2)                 AS avg_order_price,
    SUM(i.freight_value)                                 AS freight
FROM olist_gold.fact_order_items AS i
JOIN olist_gold.dim_product      AS p ON i.product_id = p.product_id
JOIN olist_gold.fact_orders      AS o ON i.order_id = o.order_id
WHERE o.order_status NOT IN ('canceled', 'unavailable')
GROUP BY 1;



--==============vw_delilvery_by_state===============
CREATE OR REPLACE VIEW olist_gold.vw_delivery_by_state AS
SELECT
    c.state,
    COUNT(*)                                              AS delivered_orders,
    ROUND(AVG(o.delivery_days), 1)                        AS avg_delivery_days,
    COUNT_IF(o.is_late)                                   AS late_orders,
    ROUND(100.0 * COUNT_IF(o.is_late) / COUNT(*), 2)      AS late_rate_pct,
    ROUND(AVG(CASE WHEN o.is_late THEN o.delivery_delay_days END), 1)
                                                          AS avg_days_late
FROM olist_gold.fact_orders  AS o
JOIN olist_gold.dim_customer AS c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
  AND o.delivered_customer_ts IS NOT NULL
GROUP BY 1;


--==============vm_payment_summary===============
CREATE OR REPLACE VIEW olist_gold.vw_payment_summary AS
SELECT
    payment_type,
    COUNT(*)                                                                AS payments,
    COUNT(DISTINCT order_id)                                                AS orders,
    SUM(payment_value)                                                      AS total_value,
    ROUND(100.0 * SUM(payment_value) / SUM(SUM(payment_value)) OVER (), 2)  AS value_share_pct,
    ROUND(CAST(SUM(payment_value) AS double) / COUNT(*), 2)                 AS avg_payment,
    ROUND(AVG(payment_installment), 2)                                     AS avg_installments
FROM olist_gold.fact_payments
GROUP BY 1;


--==============vm_seller_performance===============
CREATE OR REPLACE VIEW olist_gold.vw_seller_performance AS
WITH order_scores AS (
    SELECT order_id, AVG(review_score) AS score
    FROM olist_gold.fact_reviews
    GROUP BY order_id
)
SELECT
    i.seller_id,
    COUNT(DISTINCT i.order_id)     AS orders,
    SUM(i.price)                   AS revenue,
    ROUND(AVG(s.score), 2)         AS avg_review_score
FROM olist_gold.fact_order_items AS i
JOIN olist_gold.fact_orders      AS o ON i.order_id = o.order_id
LEFT JOIN order_scores           AS s ON i.order_id = s.order_id
WHERE o.order_status NOT IN ('canceled', 'unavailable')
GROUP BY i.seller_id;



--==============vm_kpi_summary===============
CREATE OR REPLACE VIEW olist_gold.vw_kpi_summary AS
SELECT
    SUM(total_price)                                            AS total_revenue,
    COUNT(*)                                                    AS total_orders,
    ROUND(AVG(total_price), 2)                                  AS avg_order_value,
    ROUND(AVG(delivery_days), 1)                                AS avg_delivery_days,
    ROUND(100.0 * COUNT_IF(is_late) / COUNT(delivery_days), 2)  AS late_rate_pct,
    (SELECT ROUND(AVG(review_score), 2)
     FROM olist_gold.fact_reviews)                              AS avg_review_score
FROM olist_gold.fact_orders
WHERE order_status NOT IN ('canceled', 'unavailable')
  AND item_count > 0;