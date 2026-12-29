CREATE OR REPLACE TABLE mart_rfm_clients AS
WITH base AS (
    SELECT cu.customer_key, cu.customer_type, cu.customer_name,
           MAX(d.full_date)                  AS derniere_commande,
           COUNT(DISTINCT f.sales_order_id)  AS frequence,
           SUM(f.net_sales)                  AS montant
    FROM fact_sales f
    JOIN dim_customer cu ON cu.customer_key = f.customer_key
    JOIN dim_date d      ON d.date_key      = f.order_date_key
    GROUP BY 1, 2, 3
),
scores AS (
    SELECT *,
           DATE '2014-06-30' - derniere_commande                                AS recence_jours,
           NTILE(5) OVER (PARTITION BY customer_type ORDER BY derniere_commande) AS r_score,
           NTILE(5) OVER (PARTITION BY customer_type ORDER BY frequence)         AS f_score,
           NTILE(5) OVER (PARTITION BY customer_type ORDER BY montant)           AS m_score
    FROM base
)
SELECT *,
    CASE
        WHEN r_score >= 4 AND f_score >= 4 THEN 'Champions'
        WHEN r_score >= 3 AND f_score >= 3 THEN 'Fidèles'
        WHEN r_score >= 4 AND f_score <= 2 THEN 'Récents occasionnels'
        WHEN r_score <= 2 AND f_score >= 3 THEN 'À risque'
        WHEN r_score <= 2 AND f_score <= 2 THEN 'Perdus'
        ELSE 'À développer'
    END AS segment_rfm
FROM scores;