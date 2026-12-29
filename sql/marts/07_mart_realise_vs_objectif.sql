CREATE OR REPLACE TABLE mart_realise_vs_objectif AS
WITH objectifs AS (
    SELECT q.salesperson_key, d.year, d.quarter, SUM(q.quota_amount) AS quota
    FROM fact_sales_quota q
    JOIN dim_date d ON d.date_key = q.quota_date_key
    GROUP BY 1, 2, 3
),
realise AS (
    SELECT f.salesperson_key, d.year, d.quarter,
           SUM(f.net_sales) AS net_sales, SUM(f.margin_amount) AS margin
    FROM fact_sales f
    JOIN dim_date d ON d.date_key = f.order_date_key
    WHERE f.salesperson_key <> -1
    GROUP BY 1, 2, 3
)
SELECT COALESCE(o.salesperson_key, r.salesperson_key)  AS salesperson_key,
       s.salesperson_name,
       COALESCE(o.year, r.year)                        AS year,
       COALESCE(o.quarter, r.quarter)                  AS quarter,
       o.quota, r.net_sales, r.margin,
       r.net_sales / NULLIF(o.quota, 0)                AS taux_atteinte
FROM objectifs o
FULL OUTER JOIN realise r
  ON r.salesperson_key = o.salesperson_key AND r.year = o.year AND r.quarter = o.quarter
LEFT JOIN dim_salesperson s
  ON s.salesperson_key = COALESCE(o.salesperson_key, r.salesperson_key);