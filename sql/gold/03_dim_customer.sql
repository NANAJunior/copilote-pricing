CREATE OR REPLACE TABLE dim_customer AS
SELECT
    c.CustomerID                                                AS customer_key,
    c.AccountNumber                                             AS account_number,
    CASE WHEN c.StoreID IS NOT NULL THEN 'Revendeur' ELSE 'Particulier' END AS customer_type,
    CASE WHEN c.StoreID IS NOT NULL THEN s.Name
         ELSE 'Particulier ' || CAST(c.CustomerID AS VARCHAR) END AS customer_name,
    c.TerritoryID                                               AS territory_id
FROM raw_customer c
LEFT JOIN raw_store s ON s.BusinessEntityID = c.StoreID
UNION ALL
SELECT -1, 'INCONNU', 'Inconnu', 'Client inconnu', NULL;