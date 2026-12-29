CREATE OR REPLACE TABLE mart_pont_pvm AS
SELECT 1 AS ordre, 'CA S1 2013' AS etape, SUM(r0) AS montant FROM mart_pvm_detail
UNION ALL SELECT 2, 'Effet volume',      SUM(effet_volume)   FROM mart_pvm_detail
UNION ALL SELECT 3, 'Effet mix',         SUM(effet_mix)      FROM mart_pvm_detail
UNION ALL SELECT 4, 'Effet prix',        SUM(effet_prix)     FROM mart_pvm_detail
UNION ALL SELECT 5, 'Nouveaux produits', SUM(effet_nouveaux) FROM mart_pvm_detail
UNION ALL SELECT 6, 'Produits arrêtés',  SUM(effet_arretes)  FROM mart_pvm_detail
UNION ALL SELECT 7, 'CA S1 2014',        SUM(r1)             FROM mart_pvm_detail;