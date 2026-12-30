CREATE OR REPLACE TABLE dim_competitor AS
SELECT ROW_NUMBER() OVER (ORDER BY competitor) AS competitor_key,
       competitor                               AS competitor_name
FROM (SELECT DISTINCT competitor FROM raw_competitor_prices);