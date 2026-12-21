CREATE OR REPLACE TABLE dim_territory AS
SELECT TerritoryID AS territory_key, Name AS territory_name,
       CountryRegionCode AS country_code, "Group" AS region_group
FROM raw_sales_territory
UNION ALL
SELECT -1, 'Inconnu', NULL, 'Inconnu';