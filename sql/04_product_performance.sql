WITH product_summary AS (

    SELECT
        'Wine' AS product_category,
        SUM(wine_spending) AS total_spending,
        AVG(wine_spending) AS average_spending
    FROM marketing_customers

    UNION ALL

    SELECT
        'Meat',
        SUM(meat_spending),
        AVG(meat_spending)
    FROM marketing_customers

    UNION ALL

    SELECT
        'Fish',
        SUM(fish_spending),
        AVG(fish_spending)
    FROM marketing_customers

    UNION ALL

    SELECT
        'Fruit',
        SUM(fruit_spending),
        AVG(fruit_spending)
    FROM marketing_customers

    UNION ALL

    SELECT
        'Sweets',
        SUM(sweet_spending),
        AVG(sweet_spending)
    FROM marketing_customers

    UNION ALL

    SELECT
        'Gold Products',
        SUM(gold_spending),
        AVG(gold_spending)
    FROM marketing_customers

)

SELECT
    product_category,
    total_spending,
    ROUND(average_spending, 2) AS average_spending,

    ROUND(
        total_spending * 100.0 /
        SUM(total_spending) OVER (),
        2
    ) AS spending_share

FROM product_summary

ORDER BY total_spending DESC;
