CREATE OR REPLACE TABLE dim_promotion AS
SELECT SpecialOfferID               AS promotion_key,
       Description                  AS promotion_name,
       Type                         AS promotion_type,
       Category                     AS promotion_category,
       CAST(DiscountPct AS DOUBLE)  AS discount_pct,
       CAST(StartDate AS DATE)      AS start_date,
       CAST(EndDate AS DATE)        AS end_date,
       MinQty                       AS min_qty,
       MaxQty                       AS max_qty
FROM raw_special_offer;