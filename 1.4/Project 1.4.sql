
---ЗАВДАННЯ 1.4. Знайди кампанію, що мала найбільший приріст охоплення (reach) місяць-до-місяця, обчислений як абсолютна різниця між охопленням поточного та попереднього місяця.

WITH all_ads AS
(
SELECT
date_trunc('month', ad_date)::date AS num_month,
campaign_name,
COALESCE(spend, 0) AS facebook_adset,
COALESCE(impressions, 0) AS impressions,
COALESCE(reach, 0) AS reach,
COALESCE(clicks, 0) AS clicks,
COALESCE(leads, 0) AS leads,
COALESCE(value, 0) AS value
FROM facebook_ads_basic_daily fabd
LEFT JOIN facebook_campaign fc
ON fabd.campaign_id = fc.campaign_id
LEFT JOIN facebook_adset fa
ON fabd.adset_id = fa.adset_id
UNION ALL
SELECT
date_trunc('month', ad_date)::date AS num_month,
campaign_name,
COALESCE(spend, 0) AS spend,
COALESCE(impressions, 0) AS impressions,
COALESCE(reach, 0) AS reach,
COALESCE(clicks, 0) AS clicks,
COALESCE(leads, 0) AS leads,
COALESCE(value, 0) AS value
FROM google_ads_basic_daily gabd),
sum_reach_by_month AS
(SELECT
num_month, campaign_name, sum(reach) AS sum_reach_month
FROM all_ads
WHERE reach > 0
GROUP BY num_month, campaign_name
),
max_diff AS
(SELECT num_month, campaign_name, sum_reach_month,
LAG(sum_reach_month, 1) OVER (PARTITION BY campaign_name ORDER BY num_month) AS reach_prev_month,
sum_reach_month - LAG(sum_reach_month) OVER (PARTITION BY campaign_name ORDER BY num_month asc) AS reach_month_different
FROM sum_reach_by_month
ORDER BY campaign_name
)
SELECT *
FROM max_diff
WHERE reach_prev_month IS not null
ORDER BY reach_month_different DESC
LIMIT 1


