SELECT 'dim_users' AS table_name, COUNT(*) AS row_count FROM dim_users
UNION ALL
SELECT 'fact_funnel_events', COUNT(*) FROM fact_funnel_events
UNION ALL
SELECT 'fact_orders', COUNT(*) FROM fact_orders;

SELECT
    COUNT(*) FILTER (WHERE user_id IS NULL) AS null_user_ids,
    COUNT(*) FILTER (WHERE signup_date IS NULL) AS null_signup_dates,
    COUNT(*) - COUNT(DISTINCT user_id) AS duplicate_users
FROM dim_users;

SELECT
    COUNT(*) FILTER (WHERE order_id IS NULL) AS null_order_ids,
    COUNT(*) FILTER (WHERE revenue < 0) AS negative_revenue_rows
FROM fact_orders;
