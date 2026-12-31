SELECT
    age_group,
    COUNT(*) AS total_customers,
    SUM(accepted_any_campaign) AS customers_accepted,
    ROUND(
        AVG(accepted_any_campaign) * 100, 2
    ) AS engagement_rate,
    ROUND(
        AVG(total_spending), 2
    ) AS average_spending

FROM marketing_customers

WHERE age_group IS NOT NULL

GROUP BY age_group

ORDER BY
    CASE age_group
        WHEN 'Under 25' THEN 1
        WHEN '25–34' THEN 2
        WHEN '35–44' THEN 3
        WHEN '45–54' THEN 4
        WHEN '55–64' THEN 5
        WHEN '65+' THEN 6
    END;
