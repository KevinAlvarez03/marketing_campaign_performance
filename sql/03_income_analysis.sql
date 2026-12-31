WITH income_segments AS (

    SELECT
        customer_id,
        annual_income,
        total_spending,
        total_purchases,
        accepted_any_campaign,

        CASE
            WHEN annual_income < 25000 THEN 'Below 25,000'
            WHEN annual_income < 50000 THEN '25,000–49,999'
            WHEN annual_income < 75000 THEN '50,000–74,999'
            WHEN annual_income < 100000 THEN '75,000–99,999'
            ELSE '100,000+'
        END AS income_group

    FROM marketing_customers

    WHERE annual_income IS NOT NULL
      AND extreme_income_flag = 0

)

SELECT
    income_group,
    COUNT(*) AS total_customers,
    ROUND(AVG(annual_income), 2) AS average_income,
    ROUND(AVG(total_spending), 2) AS average_spending,
    ROUND(AVG(total_purchases), 2) AS average_purchases,
    ROUND(
        AVG(accepted_any_campaign) * 100, 2
    ) AS engagement_rate

FROM income_segments

GROUP BY income_group

ORDER BY MIN(annual_income);
