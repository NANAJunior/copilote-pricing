CREATE OR REPLACE TABLE stg_product AS
SELECT
    p.ProductID                            AS product_id,
    p.ProductNumber                        AS product_number,
    p.Name                                 AS product_name,
    p.Color                                AS color,
    p.Size                                 AS size,
    COALESCE(s.Name, 'Non classé')         AS subcategory,
    COALESCE(c.Name, 'Non classé')         AS category,
    CAST(p.StandardCost AS DOUBLE)         AS standard_cost_current,
    CAST(p.ListPrice AS DOUBLE)            AS list_price_current,
    CAST(p.SellStartDate AS DATE)          AS sell_start_date,
    CAST(p.SellEndDate AS DATE)            AS sell_end_date,
    CAST(p.DiscontinuedDate AS DATE)       AS discontinued_date,
    current_timestamp                      AS transformed_at
FROM raw_product p
LEFT JOIN raw_product_subcategory s ON s.ProductSubcategoryID = p.ProductSubcategoryID
LEFT JOIN raw_product_category    c ON c.ProductCategoryID    = s.ProductCategoryID;