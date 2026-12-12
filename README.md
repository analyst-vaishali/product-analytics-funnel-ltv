# User Conversion Funnel, Cohort Retention & Channel LTV

An end-to-end product analytics portfolio project analyzing user funnel progression, monthly buyer cohort retention, and acquisition channel lifetime value (LTV) using **Python**, **DuckDB (SQL)**, and **Tableau Public**.

🔗 **[View Interactive Dashboard on Tableau Public](YOUR_TABLEAU_PUBLIC_URL)**
![Dashboard Preview](dashboard/dashboard_preview.png)

---

## Business Problem & Objectives
Product and growth teams need clear visibility into where prospective users drop off before purchasing, how well acquired cohorts retain over time, and which acquisition channels deliver the highest revenue per user. This project models an e-commerce user journey across `25,000` users in 2025 to answer three core questions:
1. **Funnel Conversion:** Where is the sharpest drop-off between initial landing and completed purchase?
2. **Cohort Retention:** How does monthly active buyer retention evolve across subsequent months (`Month 0` to `Month 11`)?
3. **Channel LTV:** Which acquisition channels generate the strongest per-user lifetime value and repeat purchase behavior?

---

## Data Architecture
The synthetic dataset models a relational star schema covering `2025-01-01` through `2025-12-31`:
* **`dim_users` (`25,000` rows):** User attributes including `user_id`, `signup_date`, `acquisition_channel` (`Organic Search`, `Paid Ads`, `Referral`, `Email`, `Direct`), and `device_type` (`Mobile`, `Desktop`).
* **`fact_funnel_events`:** Event-level progression (`event_id`, `user_id`, `event_name`) across five stages: `1. Landing`, `2. Product View`, `3. Account Signup`, `4. Add to Cart`, and `5. Purchase`.
* **`fact_orders` (`1,345` purchases):** Transaction-level revenue records (`order_id`, `user_id`, `order_date`, `order_value`).

---

## Key Analytical Insights
* **Overall Conversion Rate (`5.38%`):** Out of `25,000` landing users, `1,345` completed a purchase.
* **Critical Funnel Bottleneck (`61.21%` Drop-off):** The steepest stage-over-stage drop occurs between **Account Signup** and **Add to Cart**, making post-signup onboarding and product discovery the highest-leverage areas for experimentation.
* **Channel LTV Performance:** **Referral** leads all channels at **`$7.62`** revenue per landing user, followed by **Organic Search (`$6.60`)**, **Direct (`$6.28`)**, **Paid Ads (`$5.31`)**, and **Email (`$4.78`)**.
* **Cohort Retention Decay:** Buyer activity peaks in `Month 0` (`~5.0%–6.1%` active buyers across monthly cohorts) and tapers into `Month 1` (`~0.9%–1.5%`) and beyond, highlighting opportunities for automated post-purchase retention flows.

---

## SQL Methodology (`sql/`)
All transformations are written in SQL using Common Table Expressions (CTEs) and window functions:
* `sql/01_data_quality.sql` — Validates duplicate `event_id` records and checks for non-positive `order_value` rows.
* `sql/02_conversion_funnel.sql` — Computes stage-by-stage user counts, overall conversion vs. landing, and step-over-step drop-off.
* `sql/03_cohort_retention.sql` — Assigns users to monthly signup cohorts and calculates active buyer retention percentages by `month_number`.
* `sql/04_channel_ltv.sql` — Aggregates total users, converting buyers, repeat buyer rate, average revenue per buyer, and revenue per landing user by channel.

---

## Repository Structure
```text
product-analytics-funnel-ltv/
├── README.md
├── requirements.txt
├── dashboard/
│   └── dashboard_preview.png
├── data/
│   ├── dim_users.csv
│   ├── fact_funnel_events.csv
│   ├── fact_orders.csv
│   ├── conversion_funnel.csv
│   ├── cohort_retention.csv
│   └── channel_ltv.csv
├── notebooks/
│   └── generate_product_analytics_data.ipynb
└── sql/
    ├── 01_data_quality.sql
    ├── 02_conversion_funnel.sql
    ├── 03_cohort_retention.sql
    └── 04_channel_ltv.sql
```

---

## Tools Used
* **Python (`pandas`, `numpy`)** — Synthetic behavioral & transactional data modeling
* **SQL / DuckDB** — CTEs, window functions, cohort indexing, and data quality checks
* **Tableau Public** — Interactive KPI cards, conversion funnel, channel LTV bar chart, and cohort retention heatmap
