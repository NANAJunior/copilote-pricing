CREATE OR REPLACE TABLE mart_indice_prix AS
WITH nous AS (
    SELECT model_name, category, subcategory, AVG(list_price) AS our_price
    FROM dim_product WHERE is_current
    GROUP BY 1, 2, 3
),
marche AS (
    SELECT model_name,
           COUNT(*)       AS nb_prix,
           AVG(price_usd) AS competitor_avg_price,
           MIN(price_usd) AS competitor_min_price,
           MAX(price_usd) AS competitor_max_price
    FROM fact_competitor_price
    GROUP BY 1
),
cible AS (
    SELECT DISTINCT category, price_index_min, price_index_max FROM raw_pricing_policy
)
SELECT n.model_name, n.category, n.subcategory,
       n.our_price, m.nb_prix,
       m.competitor_avg_price, m.competitor_min_price, m.competitor_max_price,
       100 * n.our_price / m.competitor_avg_price AS price_index,
       c.price_index_min, c.price_index_max,
       CASE WHEN 100 * n.our_price / m.competitor_avg_price < c.price_index_min THEN 'Sous la cible'
            WHEN 100 * n.our_price / m.competitor_avg_price > c.price_index_max THEN 'Au-dessus de la cible'
            ELSE 'Dans la cible' END                AS positionnement
FROM nous n
JOIN marche m USING (model_name)
LEFT JOIN cible c ON c.category = n.category;