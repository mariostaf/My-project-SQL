---ЗАВДАННЯ №3 Відобрази кампанію з найвищим рівнем загального тижневого value (не забудь вказати тиждень та значення рекорду).

WITH all_ads AS
(
SELECT date_trunc('week', ad_date)::date AS week_start, campaign_name, coalesce(value, 0) AS value
FROM facebook_ads_basic_daily fabd
LEFT JOIN facebook_campaign fc
ON fabd.campaign_id = fc.campaign_id
LEFT JOIN facebook_adset fa
ON fabd.adset_id = fa.adset_id
UNION ALL
SELECT date_trunc('week', ad_date)::date AS week_start, campaign_name, coalesce(value, 0) AS value
FROM google_ads_basic_daily gabd
)
SELECT week_start, campaign_name, sum(value) AS sum_value
FROM all_ads
GROUP BY 1,2
ORDER BY sum_value DESC
LIMIT 1


