---Завдання 1. Дослідження деталей онлайн-кампаній
---Напиши запит, який для кожної дати виведе агреговані показники (середнє, максимум та мінімум) окремо для платформ Google та Facebook в одній таблиці.

WITH all_ads AS 
(
SELECT 
ad_date,
'Facebook' AS media_source, 
campaign_name,
COALESCE(spend, 0) AS spend,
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
ad_date,
'Google' AS media_source, 
campaign_name,
COALESCE(spend, 0) AS spend,
COALESCE(impressions, 0) AS impressions, 
COALESCE(reach, 0) AS reach, 
COALESCE(clicks, 0) AS clicks,
COALESCE(leads, 0) AS leads,
COALESCE(value, 0) AS value
FROM google_ads_basic_daily gabd
)
SELECT 
ad_date, 
media_source, campaign_name, 
round(avg(spend), 2) AS avg_spend, round(max(spend), 2) AS max_spend, round(min(spend), 2) AS min_spend
FROM all_ads 
GROUP BY 1, 2, 3
ORDER BY ad_date, media_source;