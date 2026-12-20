CREATE OR REPLACE TABLE stg_order_lines AS
SELECT
    sales_order_detail_id, sales_order_id, order_date, ship_date, channel,
    customer_id, sales_person_id, territory_id, product_id, special_offer_id,
    quantity, list_price, unit_price, promo_discount_pct, unit_cost,
    1 - unit_price / NULLIF(list_price, 0)         AS channel_discount_pct,
    quantity * list_price                          AS gross_sales_list,
    quantity * (list_price - unit_price)           AS channel_discount_amount,
    quantity * unit_price * promo_discount_pct     AS promo_discount_amount,
    line_total                                     AS net_sales,
    quantity * unit_cost                           AS cost_amount,
    line_total - quantity * unit_cost              AS margin_amount,
    line_total < quantity * unit_cost              AS is_below_cost,
    cost_is_estimated,
    list_price_is_estimated,
    unit_cost IS NULL                              AS is_cost_missing,
    current_timestamp                              AS transformed_at
FROM int_order_lines_checked
WHERE reject_reason IS NULL;