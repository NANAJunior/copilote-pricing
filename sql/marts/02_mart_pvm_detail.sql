CREATE OR REPLACE TABLE mart_pvm_detail AS
WITH params AS (
    SELECT DATE '2013-01-01' AS p0_start, DATE '2013-06-30' AS p0_end,
           DATE '2014-01-01' AS p1_start, DATE '2014-06-30' AS p1_end
),
ventes AS (
    SELECT p.product_id, p.product_name, p.category,
           c.channel_name AS channel,
           CASE WHEN d.full_date BETWEEN pa.p0_start AND pa.p0_end THEN 'P0'
                WHEN d.full_date BETWEEN pa.p1_start AND pa.p1_end THEN 'P1' END AS periode,
           f.quantity, f.net_sales
    FROM fact_sales f
    JOIN dim_date d    ON d.date_key    = f.order_date_key
    JOIN dim_product p ON p.product_key = f.product_key
    JOIN dim_channel c ON c.channel_key = f.channel_key
    CROSS JOIN params pa
),
par_article AS (
    SELECT product_id, product_name, category, channel,
           COALESCE(SUM(quantity)  FILTER (WHERE periode = 'P0'), 0) AS q0,
           COALESCE(SUM(net_sales) FILTER (WHERE periode = 'P0'), 0) AS r0,
           COALESCE(SUM(quantity)  FILTER (WHERE periode = 'P1'), 0) AS q1,
           COALESCE(SUM(net_sales) FILTER (WHERE periode = 'P1'), 0) AS r1
    FROM ventes
    WHERE periode IS NOT NULL
    GROUP BY 1, 2, 3, 4
),
statut AS (
    SELECT *,
           CASE WHEN q0 > 0 AND q1 > 0 THEN 'Continu'
                WHEN q1 > 0 THEN 'Nouveau'
                ELSE 'Arrêté' END       AS statut,
           r0 / NULLIF(q0, 0)           AS p0,
           r1 / NULLIF(q1, 0)           AS p1
    FROM par_article
),
totaux AS (   -- volumes totaux des articles présents sur les deux périodes
    SELECT SUM(q0) AS q0_tot, SUM(q1) AS q1_tot
    FROM statut WHERE statut = 'Continu'
)
SELECT s.*,
    CASE WHEN s.statut = 'Continu'
         THEN s.p0 * (s.q0 / t.q0_tot) * (t.q1_tot - t.q0_tot) ELSE 0 END AS effet_volume,
    CASE WHEN s.statut = 'Continu'
         THEN s.p0 * (s.q1 - s.q0 * t.q1_tot / t.q0_tot) ELSE 0 END       AS effet_mix,
    CASE WHEN s.statut = 'Continu'
         THEN (s.p1 - s.p0) * s.q1 ELSE 0 END                            AS effet_prix,
    CASE WHEN s.statut = 'Nouveau' THEN s.r1 ELSE 0 END                  AS effet_nouveaux,
    CASE WHEN s.statut = 'Arrêté'  THEN -s.r0 ELSE 0 END                 AS effet_arretes
FROM statut s
CROSS JOIN totaux t;