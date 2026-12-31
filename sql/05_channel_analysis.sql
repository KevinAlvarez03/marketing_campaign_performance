WITH channel_summary AS (

    SELECT
        'Store' AS channel,
        SUM(store_purchases) AS total_purchases,
        AVG(store_purchases) AS average_purchases,
        SUM(
            CASE WHEN store_purchases > 0
            THEN 1 ELSE 0 END
        ) AS active_customers,
        COUNT(*) AS total_customers

    FROM marketing_customers

    UNION ALL

    SELECT
        'Website',
        SUM(web_purchases),
        AVG(web_purchases),
        SUM(
            CASE WHEN web_purchases > 0
            THEN 1 ELSE 0 END
        ),
        COUNT(*)

    FROM marketing_customers

    UNION ALL

    SELECT
        'Catalogue',
        SUM(catalogue_purchases),
        AVG(catalogue_purchases),
        SUM(
            CASE WHEN catalogue_purchases > 0
            THEN 1 ELSE 0 END
        ),
        COUNT(*)

    FROM marketing_customers

)

SELECT
    channel,
    total_purchases,
    ROUND(average_purchases, 2) AS average_purchases,
    active_customers,

    ROUND(
        total_purchases * 100.0 /
        SUM(total_purchases) OVER (),
        2
    ) AS purchase_share,

    ROUND(
        active_customers * 100.0 /
        total_customers,
        2
    ) AS channel_adoption_rate

FROM channel_summary

ORDER BY total_purchases DESC;
