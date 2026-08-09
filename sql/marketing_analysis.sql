-- Customer Acquisition & Campaign Performance SQL Pack
-- PostgreSQL / Snowflake-style SQL

-- 1. Channel performance: spend, CAC, ROAS
SELECT
    c.channel,
    ROUND(SUM(d.spend),2) AS spend,
    SUM(d.conversions) AS conversions,
    ROUND(SUM(d.spend)/NULLIF(SUM(d.conversions),0),2) AS cac,
    ROUND(SUM(d.revenue)/NULLIF(SUM(d.spend),0),2) AS roas
FROM campaign_daily d
JOIN campaigns c ON d.campaign_id = c.campaign_id
GROUP BY c.channel
ORDER BY roas DESC;

-- 2. Campaign performance ranking
WITH performance AS (
    SELECT
        c.campaign_name,
        c.channel,
        SUM(d.spend) AS spend,
        SUM(d.conversions) AS conversions,
        SUM(d.revenue) AS revenue
    FROM campaign_daily d
    JOIN campaigns c ON d.campaign_id = c.campaign_id
    GROUP BY c.campaign_name, c.channel
)
SELECT
    *,
    ROUND(spend/NULLIF(conversions,0),2) AS cac,
    ROUND(revenue/NULLIF(spend,0),2) AS roas,
    RANK() OVER (ORDER BY revenue/NULLIF(spend,0) DESC) AS roas_rank
FROM performance
ORDER BY roas_rank;

-- 3. Funnel metrics
SELECT
    channel,
    SUM(impressions) AS impressions,
    SUM(clicks) AS clicks,
    SUM(conversions) AS conversions,
    ROUND(SUM(clicks)*100.0/NULLIF(SUM(impressions),0),2) AS ctr_pct,
    ROUND(SUM(conversions)*100.0/NULLIF(SUM(clicks),0),2) AS cvr_pct
FROM (
    SELECT c.channel, d.*
    FROM campaign_daily d
    JOIN campaigns c ON d.campaign_id=c.campaign_id
) x
GROUP BY channel
ORDER BY cvr_pct DESC;

-- 4. Customer acquisition cohorts
SELECT
    DATE_TRUNC('month', signup_date) AS cohort_month,
    acquisition_channel,
    COUNT(*) AS acquired_customers
FROM customers
GROUP BY 1,2
ORDER BY 1,2;

-- 5. LTV by acquisition channel
SELECT
    c.acquisition_channel,
    COUNT(DISTINCT c.customer_id) AS customers,
    ROUND(SUM(o.revenue),2) AS revenue,
    ROUND(SUM(o.revenue)/NULLIF(COUNT(DISTINCT c.customer_id),0),2) AS ltv
FROM customers c
LEFT JOIN orders o ON c.customer_id=o.customer_id
GROUP BY c.acquisition_channel
ORDER BY ltv DESC;

-- 6. Customer payback / efficiency view
WITH channel_metrics AS (
    SELECT
        c.channel,
        SUM(d.spend) AS spend,
        SUM(d.conversions) AS conversions,
        SUM(d.revenue) AS revenue
    FROM campaign_daily d
    JOIN campaigns c ON d.campaign_id=c.campaign_id
    GROUP BY c.channel
)
SELECT
    channel,
    ROUND(spend,2) AS spend,
    conversions,
    ROUND(spend/NULLIF(conversions,0),2) AS cac,
    ROUND(revenue,2) AS revenue,
    ROUND(revenue/NULLIF(spend,0),2) AS roas
FROM channel_metrics
ORDER BY spend DESC;

-- 7. A/B test summary
SELECT
    experiment_group,
    COUNT(*) AS users,
    SUM(converted) AS conversions,
    ROUND(AVG(converted)*100,2) AS conversion_rate_pct,
    ROUND(AVG(revenue),2) AS revenue_per_user
FROM experiment
GROUP BY experiment_group;

-- 8. High-value acquisition segments
SELECT
    c.acquisition_channel,
    c.device,
    c.country,
    COUNT(DISTINCT c.customer_id) AS customers,
    ROUND(SUM(o.revenue),2) AS revenue,
    ROUND(SUM(o.revenue)/NULLIF(COUNT(DISTINCT c.customer_id),0),2) AS ltv
FROM customers c
LEFT JOIN orders o ON c.customer_id=o.customer_id
GROUP BY 1,2,3
HAVING COUNT(DISTINCT c.customer_id) >= 50
ORDER BY ltv DESC;
