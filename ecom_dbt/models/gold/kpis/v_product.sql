{{
    config(
        materialized='view',
        tags=['kpi', 'v_product']
    )
}}

WITH product_sales AS (

    SELECT
        product_id,
        product_name,
        product_category,
        SUM(quantity) AS total_quantity_sold,
        SUM(order_amount) AS total_revenue

    FROM {{ ref('f_orders') }}

    GROUP BY
        product_id,
        product_name,
        product_category

),

best_selling_product AS (

    SELECT
        product_id,
        product_name,
        product_category,
        total_quantity_sold,
        total_revenue,
        RANK() OVER (
            ORDER BY total_quantity_sold DESC
        ) AS product_rank

    FROM product_sales

),

category_monthly_revenue AS (

    SELECT
        product_category,
        YEAR(order_date) AS year_number,
        MONTH(order_date) AS month_number,
        SUM(order_amount) AS category_revenue

    FROM {{ ref('f_orders') }}

    GROUP BY
        product_category,
        YEAR(order_date),
        MONTH(order_date)

),

category_growth AS (

    SELECT
        product_category,
        year_number,
        month_number,
        category_revenue,

        LAG(category_revenue) OVER (
            PARTITION BY product_category
            ORDER BY year_number, month_number
        ) AS previous_month_revenue

    FROM category_monthly_revenue

)

SELECT
    p.product_id,
    p.product_name,
    p.product_category,

    p.total_quantity_sold,
    p.total_revenue,

    p.product_rank,

    g.year_number,
    g.month_number,
    g.category_revenue,

    ROUND(
        (
            (g.category_revenue - g.previous_month_revenue)
            / NULLIF(g.previous_month_revenue, 0)
        ) * 100,
        2
    ) AS category_growth_percentage,

    CURRENT_TIMESTAMP() AS elt_dt_insert

FROM best_selling_product p

LEFT JOIN category_growth g
    ON p.product_category = g.product_category