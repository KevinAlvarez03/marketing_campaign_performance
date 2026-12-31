SELECT
    'Campaign 1' AS campaign,
    COUNT(*) AS total_customers,
    SUM(campaign_1) AS accepted,
    ROUND(AVG(campaign_1) * 100, 2) AS acceptance_rate
FROM marketing_customers

UNION ALL

SELECT
    'Campaign 2',
    COUNT(*),
    SUM(campaign_2),
    ROUND(AVG(campaign_2) * 100, 2)
FROM marketing_customers

UNION ALL

SELECT
    'Campaign 3',
    COUNT(*),
    SUM(campaign_3),
    ROUND(AVG(campaign_3) * 100, 2)
FROM marketing_customers

UNION ALL

SELECT
    'Campaign 4',
    COUNT(*),
    SUM(campaign_4),
    ROUND(AVG(campaign_4) * 100, 2)
FROM marketing_customers

UNION ALL

SELECT
    'Campaign 5',
    COUNT(*),
    SUM(campaign_5),
    ROUND(AVG(campaign_5) * 100, 2)
FROM marketing_customers

UNION ALL

SELECT
    'Last Campaign',
    COUNT(*),
    SUM(last_campaign_response),
    ROUND(AVG(last_campaign_response) * 100, 2)
FROM marketing_customers

ORDER BY acceptance_rate DESC;
