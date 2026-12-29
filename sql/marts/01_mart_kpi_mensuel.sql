CREATE OR REPLACE TABLE mart_kpi_mensuel AS
SELECT
    d.year_month, d.year, d.month,
    p.category,
    c.channel_name                                             AS channel,
    COUNT(DISTINCT f.sales_order_id)                           AS orders,
    SUM(f.quantity)                                            AS units,
    SUM(f.gross_sales_list)                                    AS gross_sales_list,
    SUM(f.channel_discount_amount)                             AS channel_discount,
    SUM(f.promo_discount_amount)                               AS promo_discount,
    SUM(f.net_sales)                                           AS net_sales,
    SUM(f.cost_amount)                                         AS cost,
    SUM(f.margin_amount)                                       AS margin,
    SUM(f.margin_amount) / NULLIF(SUM(f.net_sales), 0)         AS margin_pct,
    1 - SUM(f.net_sales) / NULLIF(SUM(f.gross_sales_list), 0)  AS total_discount_pct,
    COUNT(*) FILTER (WHERE f.is_below_cost)                    AS lines_below_cost
FROM fact_sales f
JOIN dim_date d    ON d.date_key    = f.order_date_key
JOIN dim_product p ON p.product_key = f.product_key
JOIN dim_channel c ON c.channel_key = f.channel_key
GROUP BY ALL;