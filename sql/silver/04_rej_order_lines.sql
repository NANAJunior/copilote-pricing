CREATE OR REPLACE TABLE rej_order_lines AS
SELECT *, current_timestamp AS rejected_at
FROM int_order_lines_checked
WHERE reject_reason IS NOT NULL;