{{
    config(
        materialized='view',
        tags=['kpi', 'v_customer']
    )
}}

WITH customers AS (

    SELECT *
    FROM {{ ref('d_customer') }}

),

orders AS (

    SELECT *
    FROM {{ ref('f_orders') }}

),

customer_orders AS (

    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(order_amount) AS lifetime_value,
        MAX(order_date) AS last_order_date

    FROM orders
    GROUP BY customer_id

),

customer_metrics AS (

    SELECT
        c.customer_id,
        c.customer_name,
        c.signup_date,

        COALESCE(o.total_orders, 0) AS total_orders,
        COALESCE(o.lifetime_value, 0) AS lifetime_value,
        o.last_order_date

    FROM customers c

    LEFT JOIN customer_orders o
        ON c.customer_id = o.customer_id

)

SELECT

    COUNT(DISTINCT customer_id) AS total_customers,

    COUNT(DISTINCT CASE
        WHEN last_order_date >= DATEADD(MONTH, -12, CURRENT_DATE())
        THEN customer_id
    END) AS active_customers,

    COUNT(DISTINCT CASE
        WHEN total_orders > 1
        THEN customer_id
    END) AS repeat_customers,

    AVG(lifetime_value) AS customer_lifetime_value,

    CURRENT_TIMESTAMP() AS elt_dt_insert

FROM customer_metrics