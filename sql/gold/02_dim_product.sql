CREATE OR REPLACE TABLE dim_product AS
WITH change_dates AS (            -- toutes les dates où le coût ou le prix change
    SELECT ProductID AS product_id, CAST(StartDate AS DATE) AS valid_from FROM raw_product_cost_history
    UNION
    SELECT ProductID, CAST(StartDate AS DATE) FROM raw_product_list_price_history
    UNION
    SELECT product_id, sell_start_date FROM stg_product
),
versions AS (                     -- une version = d'une date de changement à la suivante
    SELECT product_id, valid_from,
           CAST(LEAD(valid_from) OVER (PARTITION BY product_id ORDER BY valid_from)
                - INTERVAL 1 DAY AS DATE) AS valid_to
    FROM change_dates
),
with_cost AS (
    SELECT v.*, CAST(c.StandardCost AS DOUBLE) AS standard_cost
    FROM versions v
    ASOF LEFT JOIN raw_product_cost_history c
      ON c.ProductID = v.product_id AND v.valid_from >= CAST(c.StartDate AS DATE)
),
with_price AS (
    SELECT w.*, CAST(lp.ListPrice AS DOUBLE) AS list_price
    FROM with_cost w
    ASOF LEFT JOIN raw_product_list_price_history lp
      ON lp.ProductID = w.product_id AND w.valid_from >= CAST(lp.StartDate AS DATE)
)
SELECT
    ROW_NUMBER() OVER (ORDER BY v.product_id, v.valid_from)   AS product_key,
    v.product_id, p.product_number, p.product_name,     split_part(p.product_name, ',', 1) AS model_name, p.color, p.size,
    p.subcategory, p.category,
    COALESCE(v.standard_cost, p.standard_cost_current)        AS standard_cost,
    COALESCE(v.list_price, p.list_price_current)              AS list_price,
    v.valid_from, v.valid_to,
    v.valid_to IS NULL                                        AS is_current,
    p.sell_end_date, p.discontinued_date
FROM with_price v
JOIN stg_product p USING (product_id);