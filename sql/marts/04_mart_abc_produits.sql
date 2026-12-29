CREATE OR REPLACE TABLE mart_abc_produits AS
WITH ca AS (
    SELECT p.product_id, p.product_name, p.category, p.subcategory,
           SUM(f.net_sales)     AS net_sales,
           SUM(f.margin_amount) AS margin,
           SUM(f.quantity)      AS units
    FROM fact_sales f
    JOIN dim_product p ON p.product_key = f.product_key
    JOIN dim_date d    ON d.date_key    = f.order_date_key
    WHERE d.full_date BETWEEN DATE '2013-07-01' AND DATE '2014-06-30'
    GROUP BY 1, 2, 3, 4
),
cumul AS (
    SELECT *,
           net_sales / SUM(net_sales) OVER ()                     AS part_ca,
           SUM(net_sales) OVER (ORDER BY net_sales DESC
                                ROWS UNBOUNDED PRECEDING)
             / SUM(net_sales) OVER ()                             AS part_ca_cumulee
    FROM ca
)
SELECT *,
       margin / NULLIF(net_sales, 0)                AS margin_pct,
       RANK() OVER (ORDER BY net_sales DESC)        AS rang,
       CASE WHEN part_ca_cumulee - part_ca < 0.80 THEN 'A'
            WHEN part_ca_cumulee - part_ca < 0.95 THEN 'B'
            ELSE 'C' END                            AS classe_abc
FROM cumul;