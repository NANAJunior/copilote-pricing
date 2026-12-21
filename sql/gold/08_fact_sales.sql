CREATE OR REPLACE TABLE fact_sales AS
WITH with_product AS (            -- version du produit en vigueur à la date de vente
    SELECT l.*, dp.product_key
    FROM stg_order_lines l
    ASOF LEFT JOIN dim_product dp
      ON dp.product_id = l.product_id AND l.order_date >= dp.valid_from
)
SELECT
    w.sales_order_detail_id,
    w.sales_order_id,
    CAST(strftime(w.order_date, '%Y%m%d') AS INTEGER)   AS order_date_key,
    w.product_key,
    COALESCE(dc.customer_key, -1)                       AS customer_key,
    COALESCE(dt.territory_key, -1)                      AS territory_key,
    COALESCE(ds.salesperson_key, -1)                    AS salesperson_key,
    w.special_offer_id                                  AS promotion_key,
    CASE w.channel WHEN 'Internet' THEN 1 ELSE 2 END    AS channel_key,
    w.quantity, w.list_price, w.unit_price, w.unit_cost,
    w.gross_sales_list, w.channel_discount_amount, w.promo_discount_amount,
    w.net_sales, w.cost_amount, w.margin_amount,
    w.is_below_cost, w.cost_is_estimated
FROM with_product w
LEFT JOIN dim_customer    dc ON dc.customer_key    = w.customer_id
LEFT JOIN dim_territory   dt ON dt.territory_key   = w.territory_id
LEFT JOIN dim_salesperson ds ON ds.salesperson_key = w.sales_person_id;