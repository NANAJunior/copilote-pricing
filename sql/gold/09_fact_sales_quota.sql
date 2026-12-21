CREATE OR REPLACE TABLE fact_sales_quota AS
SELECT BusinessEntityID                                              AS salesperson_key,
       CAST(strftime(CAST(QuotaDate AS DATE), '%Y%m%d') AS INTEGER)  AS quota_date_key,
       CAST(SalesQuota AS DOUBLE)                                    AS quota_amount
FROM raw_sales_person_quota_history;