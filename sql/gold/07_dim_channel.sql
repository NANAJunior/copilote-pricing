CREATE OR REPLACE TABLE dim_channel AS
SELECT * FROM (VALUES (1, 'Internet'), (2, 'Revendeurs')) AS t(channel_key, channel_name);