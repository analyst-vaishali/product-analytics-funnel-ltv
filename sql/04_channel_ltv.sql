WITH channel_users AS (
    SELECT
        acquisition_channel,
        COUNT(DISTINCT user_id) AS total_users
    FROM dim_users
    GROUP BY acquisition_channel
),
user_orders AS (
    SELECT
        u.user_id,
        u.acquisition_channel,
        COUNT(o.order_id) AS order_count,
        COALESCE(SUM(o.revenue), 0) AS total_revenue
    FROM dim_users u
    LEFT JOIN fact_orders o
        ON u.user_id = o.user_id
    GROUP BY u.user_id, u.acquisition_channel
),
channel_summary AS (
    SELECT
        acquisition_channel,
        COUNT(*) FILTER (WHERE order_count > 0) AS converting_users,
        COUNT(*) FILTER (WHERE order_count > 1) AS repeat_buyers,
        SUM(total_revenue) AS channel_revenue
    FROM user_orders
    GROUP BY acquisition_channel
)
SELECT
    cu.acquisition_channel,
    cu.total_users,
    cs.converting_users,
    ROUND(100.0 * cs.converting_users / NULLIF(cu.total_users, 0), 2) AS buyer_conversion_pct,
    ROUND(100.0 * cs.repeat_buyers / NULLIF(cs.converting_users, 0), 2) AS repeat_buyer_rate_pct,
    ROUND(cs.channel_revenue / NULLIF(cs.converting_users, 0), 2) AS avg_revenue_per_buyer,
    ROUND(cs.channel_revenue / NULLIF(cu.total_users, 0), 2) AS revenue_per_user_ltv
FROM channel_users cu
JOIN channel_summary cs
    ON cu.acquisition_channel = cs.acquisition_channel
ORDER BY revenue_per_user_ltv DESC;
