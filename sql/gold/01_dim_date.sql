CREATE OR REPLACE TABLE dim_date AS
SELECT
    CAST(strftime(d, '%Y%m%d') AS INTEGER)   AS date_key,
    CAST(d AS DATE)                          AS full_date,
    year(d)                                  AS year,
    quarter(d)                               AS quarter,
    month(d)                                 AS month,
    strftime(d, '%Y-%m')                     AS year_month,
    ['janvier','février','mars','avril','mai','juin','juillet','août',
     'septembre','octobre','novembre','décembre'][month(d)] AS month_name,
    weekofyear(d)                            AS iso_week,
    isodow(d)                                AS day_of_week,
    isodow(d) >= 6                           AS is_weekend
FROM generate_series(DATE '2011-01-01', DATE '2014-12-31', INTERVAL 1 DAY) AS t(d);