{{
    config(
        materialized='view',
        tags=['kpi', 'v_sales']
    )
}}

WITH sales AS (

    SELECT *
    FROM {{ ref('f_sales') }}

),

revenue AS (

    SELECT
        SUM(order_amount) AS revenue,
        COUNT(DISTINCT order_id) AS total_orders

    FROM sales

),

monthly_revenue AS (

    SELECT
        year_number,
        month_number,
        month_name,
        SUM(order_amount) AS monthly_revenue

    FROM sales

    GROUP BY
        year_number,
        month_number,
        month_name

),

product_revenue AS (

    SELECT
        product_id,
        SUM(order_amount) AS product_revenue,
        SUM(quantity) AS total_quantity_sold

    FROM sales

    GROUP BY product_id

),

sales_summary AS (

    SELECT
        SUM(order_amount) AS revenue,
        SUM(order_amount) / NULLIF(COUNT(DISTINCT order_id), 0)
            AS average_order_value

    FROM sales

)

SELECT
    revenue,
    average_order_value,
    CURRENT_TIMESTAMP() AS elt_dt_insert

FROM sales_summary