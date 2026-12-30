CREATE TABLE ad_spend (
    date DATE, 
	channel TEXT, 
	campaign TEXT,
    impressions INT,
	clicks INT, 
	spend NUMERIC, 
	channel_key TEXT
);

CREATE TABLE signups (
    user_id INT PRIMARY KEY,
	signup_date DATE,
	channel TEXT,
	campaign TEXT,
    subscription_start_date DATE,
	plan TEXT,
    revenue_first_90_days NUMERIC, 
	channel_key TEXT
);



select * from ad_spend;
select * from signups;



create or replace view v_spend as 
select 
	channel_key,
	campaign, 
	sum(clicks) as clicks,
	sum(spend) as spend,
	sum(impressions) as impressions,
	round(100.0 * sum(clicks)/sum(impressions),2)as CTR_PCT,
	round(sum(spend)/sum(clicks),2)as CPC
from ad_spend
group by channel_key,campaign;




select * from v_spend;
select * from ad_spend;
select * from signups;




create or replace view v_signups as  
select 
	campaign,
	count(user_id) as signups,
	count(subscription_start_date) as paying_subs,
	sum(revenue_first_90_days) as revenue_90d
from signups
group by campaign;

select * from v_signups;




CREATE OR REPLACE VIEW v_campaign_metrics AS
SELECT s.*, u.signups, u.paying_subs, u.revenue_90d,
       ROUND(s.spend / u.signups, 2) AS cost_per_signup,
       ROUND(s.spend / u.paying_subs, 2) AS cost_per_paying_sub,
       ROUND(u.revenue_90d / s.spend, 2) AS roas
FROM v_spend s
JOIN v_signups u ON s.campaign = u.campaign;
	
select * from v_campaign_metrics;




CREATE or replace VIEW v_channel_metrics AS
SELECT channel_key,
       SUM(spend) AS spend,
       SUM(signups) AS signups,
       SUM(paying_subs) AS paying_subs,
       ROUND(SUM(spend) / SUM(signups), 2) AS cost_per_signup,
       ROUND(SUM(spend) / SUM(paying_subs), 2) AS cost_per_paying_sub,
       ROUND(SUM(revenue_90d) / SUM(spend), 2) AS roas
FROM v_campaign_metrics
GROUP BY channel_key;

select * from v_channel_metrics;




SELECT 
	SUM(spend) AS spend, 
	SUM(signups) AS signups, 
	SUM(paying_subs) AS paying_subs
FROM v_channel_metrics;





CREATE or replace VIEW v_conversion AS
SELECT channel_key,
       COUNT(*) AS signups,
       COUNT(subscription_start_date) AS paying_subs,
       ROUND(100.0 * COUNT(subscription_start_date) / COUNT(*), 2) AS conversion_pct,
       ROUND(AVG(revenue_first_90_days), 2) AS revenue_per_signup
FROM signups
GROUP BY channel_key;

select * from v_conversion;




CREATE or replace VIEW v_campaign_rankings AS
SELECT campaign, cost_per_signup, cost_per_paying_sub,
       RANK() OVER (ORDER BY cost_per_signup) AS signup_rank,
       RANK() OVER (ORDER BY cost_per_paying_sub) AS paying_rank
FROM v_campaign_metrics;

select * from v_campaign_rankings;





CREATE or replace VIEW v_monthly_spend AS
SELECT DATE_TRUNC('month', date)::date AS month, campaign, SUM(spend) AS spend
FROM ad_spend
GROUP BY 1, 2;

select * from v_monthly_spend;





CREATE or replace VIEW v_monthly_signups AS
SELECT DATE_TRUNC('month', signup_date)::date AS month, campaign,
       COUNT(*) AS signups,
       COUNT(subscription_start_date) AS paying_subs
FROM signups
GROUP BY 1, 2;

select * from v_monthly_signups;





CREATE or replace VIEW v_monthly_campaign AS
SELECT s.month, s.campaign, s.spend, u.signups, u.paying_subs,
       ROUND(s.spend / NULLIF(u.paying_subs, 0), 2) AS cost_per_paying_sub
FROM v_monthly_spend s
JOIN v_monthly_signups u ON s.month = u.month AND s.campaign = u.campaign;

select * from v_monthly_campaign;





CREATE or replace VIEW v_campaign_activity AS
SELECT campaign,
       MIN(date) AS first_date,
       MAX(date) AS last_date,
       COUNT(*) AS active_days
FROM ad_spend
GROUP BY campaign;

select * from v_campaign_activity;





CREATE or replace VIEW v_plan_mix AS
SELECT channel_key, plan, COUNT(*) AS paying_subs
FROM signups
WHERE plan IS NOT NULL
GROUP BY channel_key, plan;

select * from v_plan_mix;




CREATE OR REPLACE VIEW v_scenario AS
WITH budget_plan AS (
    SELECT
        campaign,
        spend AS h1_spend,
        paying_subs AS h1_paying_subs,
        revenue_90d,
        ROUND(124886.22 * CASE campaign
            WHEN 'brand_search'      THEN 0.10
            WHEN 'generic_search'    THEN 0.38
            WHEN 'retargeting'       THEN 0.16
            WHEN 'prospecting_video' THEN 0.17
            WHEN 'finance_blogs'     THEN 0.19
            ELSE 0
        END, 2) AS h2_budget
    FROM v_campaign_metrics
)
SELECT
    campaign,
    h1_spend,
    h1_paying_subs,
    h2_budget,
    ROUND(h2_budget * h1_paying_subs / h1_spend) AS expected_subs,
    ROUND(h2_budget * revenue_90d / h1_spend, 2) AS expected_revenue
FROM budget_plan;

select * from v_scenario;





SELECT SUM(s.h1_paying_subs) AS h1_subs,
       SUM(s.expected_subs) AS h2_subs,
       ROUND(100.0 * SUM(s.expected_subs) / SUM(s.h1_paying_subs) - 100, 1) AS subs_change_pct,
       SUM(m.revenue_90d) AS h1_revenue,
       SUM(s.expected_revenue) AS h2_revenue,
       ROUND(100.0 * SUM(s.expected_revenue) / SUM(m.revenue_90d) - 100, 1) AS revenue_change_pct
FROM v_scenario s
JOIN v_campaign_metrics m ON s.campaign = m.campaign;








