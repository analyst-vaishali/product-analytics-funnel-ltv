WITH buyer_months AS (
    SELECT DISTINCT
        u.user_id,
        DATE_TRUNC('month', CAST(u.signup_date AS DATE)) AS cohort_month,
        DATE_TRUNC('month', CAST(o.order_date AS DATE)) AS active_month
    FROM dim_users u
    JOIN fact_orders o
        ON u.user_id = o.user_id
    WHERE o.order_date IS NOT NULL
),
cohort_sizes AS (
    SELECT
        DATE_TRUNC('month', CAST(signup_date AS DATE)) AS cohort_month,
        COUNT(DISTINCT user_id) AS cohort_users
    FROM dim_users
    GROUP BY 1
),
activity_indexed AS (
    SELECT
        STRFTIME(b.cohort_month, '%Y-%m') AS cohort_month,
        (DATE_PART('year', b.active_month) - DATE_PART('year', b.cohort_month)) * 12
          + (DATE_PART('month', b.active_month) - DATE_PART('month', b.cohort_month)) AS month_number,
        COUNT(DISTINCT b.user_id) AS active_buyers,
        c.cohort_users
    FROM buyer_months b
    JOIN cohort_sizes c
        ON b.cohort_month = c.cohort_month
    GROUP BY 1, 2, c.cohort_users
)
SELECT
    cohort_month,
    month_number,
    active_buyers,
    ROUND(100.0 * active_buyers / NULLIF(cohort_users, 0), 2) AS retention_pct
FROM activity_indexed
WHERE month_number >= 0
ORDER BY cohort_month, month_number;
