CREATE OR REPLACE TABLE int_order_lines_checked AS
WITH base AS (
    SELECT
        d.SalesOrderDetailID                    AS sales_order_detail_id,
        d.SalesOrderID                          AS sales_order_id,
        CAST(h.OrderDate AS DATE)               AS order_date,
        CAST(h.ShipDate  AS DATE)               AS ship_date,
        CASE WHEN h.OnlineOrderFlag THEN 'Internet' ELSE 'Revendeurs' END AS channel,
        h.CustomerID                            AS customer_id,
        h.SalesPersonID                         AS sales_person_id,
        h.TerritoryID                           AS territory_id,
        d.ProductID                             AS product_id,
        d.SpecialOfferID                        AS special_offer_id,
        d.OrderQty                              AS quantity,
        CAST(d.UnitPrice AS DOUBLE)             AS unit_price,
        CAST(d.UnitPriceDiscount AS DOUBLE)     AS promo_discount_pct,
        CAST(d.LineTotal AS DOUBLE)             AS line_total,
        h.SalesOrderID IS NOT NULL              AS has_header,
        p.ProductID IS NOT NULL                 AS has_product,
        COUNT(*) OVER (PARTITION BY d.SalesOrderDetailID) AS nb_occurrences
    FROM raw_sales_order_detail d
    LEFT JOIN raw_sales_order_header h ON h.SalesOrderID = d.SalesOrderID
    LEFT JOIN raw_product p            ON p.ProductID    = d.ProductID
),
with_cost AS (
    -- Coût en vigueur à la date, sinon dernier coût connu (règle qualité)
    SELECT b.*,
           CAST(c.StandardCost AS DOUBLE) AS unit_cost,
           COALESCE(c.EndDate IS NOT NULL AND b.order_date > CAST(c.EndDate AS DATE), FALSE) AS cost_is_estimated
    FROM base b
    ASOF LEFT JOIN raw_product_cost_history c
      ON c.ProductID = b.product_id AND b.order_date >= CAST(c.StartDate AS DATE)
),
with_price AS (
    -- Prix catalogue en vigueur à la date, sinon dernier prix connu
    SELECT w.*,
           CAST(lp.ListPrice AS DOUBLE) AS list_price,
           COALESCE(lp.EndDate IS NOT NULL AND w.order_date > CAST(lp.EndDate AS DATE), FALSE) AS list_price_is_estimated
    FROM with_cost w
    ASOF LEFT JOIN raw_product_list_price_history lp
      ON lp.ProductID = w.product_id AND w.order_date >= CAST(lp.StartDate AS DATE)
)
SELECT *,
    CASE
        WHEN NOT has_header        THEN 'EN_TETE_ABSENT'
        WHEN NOT has_product       THEN 'PRODUIT_INCONNU'
        WHEN nb_occurrences > 1    THEN 'DOUBLON'
        WHEN quantity <= 0         THEN 'QUANTITE_INVALIDE'
        WHEN unit_price <= 0       THEN 'PRIX_INVALIDE'
        WHEN promo_discount_pct < 0 OR promo_discount_pct >= 1 THEN 'REMISE_HORS_BORNES'
        WHEN ABS(line_total - quantity * unit_price * (1 - promo_discount_pct)) > 0.01 THEN 'MONTANT_INCOHERENT'
        ELSE NULL
    END AS reject_reason
FROM with_price;