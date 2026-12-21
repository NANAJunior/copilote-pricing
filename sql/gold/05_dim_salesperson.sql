CREATE OR REPLACE TABLE dim_salesperson AS
SELECT sp.BusinessEntityID                  AS salesperson_key,
       p.FirstName || ' ' || p.LastName     AS salesperson_name,
       sp.TerritoryID                       AS territory_id,
       CAST(sp.CommissionPct AS DOUBLE)     AS commission_pct
FROM raw_sales_person sp
LEFT JOIN raw_person p ON p.BusinessEntityID = sp.BusinessEntityID
UNION ALL
SELECT -1, 'Sans commercial (Internet)', NULL, NULL;