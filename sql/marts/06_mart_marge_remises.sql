CREATE OR REPLACE TABLE mart_marge_remises AS
SELECT p.category, p.subcategory,
       c.channel_name                                                       AS channel,
       COUNT(*)                                                             AS lines,
       SUM(f.gross_sales_list)                                              AS gross_sales_list,
       SUM(f.channel_discount_amount)                                       AS channel_discount,
       SUM(f.promo_discount_amount)                                         AS promo_discount,
       SUM(f.net_sales)                                                     AS net_sales,
       SUM(f.margin_amount)                                                 AS margin,
       SUM(f.margin_amount) / NULLIF(SUM(f.net_sales), 0)                   AS margin_pct,
       SUM(f.channel_discount_amount) / NULLIF(SUM(f.gross_sales_list), 0)  AS channel_discount_pct,
       COUNT(*) FILTER (WHERE f.is_below_cost)                              AS lines_below_cost,
       SUM(f.margin_amount) FILTER (WHERE f.is_below_cost)                  AS loss_below_cost,
       COUNT(*) FILTER (WHERE (f.channel_discount_amount + f.promo_discount_amount)
                              / NULLIF(f.gross_sales_list, 0)
                              > pol.max_total_discount_pct + 0.001)          AS lines_above_discount_cap,
       COUNT(*) FILTER (WHERE f.margin_amount / NULLIF(f.net_sales, 0)
                              < pol.min_margin_pct)                          AS lines_below_min_margin,
       MAX(pol.min_margin_pct)                                              AS policy_min_margin_pct,
       MAX(pol.max_total_discount_pct)                                      AS policy_max_total_discount_pct
FROM fact_sales f
JOIN dim_product p ON p.product_key = f.product_key
JOIN dim_channel c ON c.channel_key = f.channel_key
LEFT JOIN raw_pricing_policy pol
       ON pol.category = p.category AND pol.channel = c.channel_name
GROUP BY 1, 2, 3;