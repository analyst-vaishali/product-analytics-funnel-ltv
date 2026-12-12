WITH stage_order AS (
    SELECT '1. Landing' AS stage, 1 AS stage_num
    UNION ALL SELECT '2. Product View', 2
    UNION ALL SELECT '3. Account Signup', 3
    UNION ALL SELECT '4. Add to Cart', 4
    UNION ALL SELECT '5. Purchase', 5
),
stage_users AS (
    SELECT
        s.stage,
        s.stage_num,
        COUNT(DISTINCT e.user_id) AS users
    FROM stage_order s
    LEFT JOIN fact_funnel_events e
        ON e.stage = s.stage
    GROUP BY s.stage, s.stage_num
),
funnel_calc AS (
    SELECT
        stage,
        stage_num,
        users,
        FIRST_VALUE(users) OVER (ORDER BY stage_num) AS landing_users,
        LAG(users) OVER (ORDER BY stage_num) AS prev_stage_users
    FROM stage_users
)
SELECT
    stage,
    stage_num,
    users,
    ROUND(100.0 * users / NULLIF(landing_users, 0), 2) AS pct_of_landing,
    ROUND(100.0 * (1.0 - (1.0 * users / NULLIF(prev_stage_users, 0))), 2) AS drop_off_pct_from_prev
FROM funnel_calc
ORDER BY stage_num;
