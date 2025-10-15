---Завдання 1. Дослідження деталей онлайн-кампаній
---Знайди 5 днів з найбільшим загальним ROMI, враховуючи дані з платформ Google та Facebook разом. Виведи дати та відповідні значення ROMI у порядку спадання.

WITH all_ads AS 
(
SELECT ad_date, spend, value
FROM facebook_ads_basic_daily
UNION all
SELECT ad_date, spend, value
FROM google_ads_basic_daily
), aggr AS (
SELECT ad_date,
sum(spend) AS total_spend, 
sum(value) AS total_value
FROM all_ads
GROUP BY ad_date
), romi AS 
(
SELECT ad_date, 
CASE WHEN total_spend > 0 THEN round(((total_value::numeric - total_spend::numeric)*100 / total_spend::numeric), 2)
	ELSE 0
END AS romi
FROM aggr)
SELECT * FROM romi
ORDER BY romi DESC
LIMIT 5;
