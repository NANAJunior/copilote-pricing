CREATE OR REPLACE TABLE fact_competitor_price AS
SELECT c.model_name,
       dc.competitor_key,
       CAST(strftime(CAST(c.date_releve AS DATE), '%Y%m%d') AS INTEGER) AS date_releve_key,
       c.competitor_product, c.url,
       CAST(c.price AS DOUBLE)     AS price,
       c.currency,
       CAST(c.price_usd AS DOUBLE) AS price_usd,
       c.in_promo, c.comparability_note,
       c.price_verified
FROM raw_competitor_prices c
JOIN dim_competitor dc ON dc.competitor_name = c.competitor;