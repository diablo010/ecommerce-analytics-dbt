with stg_customers as (

    select * from {{ ref('stg_customers') }}
  
),

stg_order_items as (

    select * from {{ ref('stg_order_items') }}
  
),

stg_orders as (

    select * from {{ ref('stg_orders') }}
  
),

stg_products as (

    select * from {{ ref('stg_products') }}
  
)

select 
    o.order_id
    , o.customer_id
    , c.first_name || ' ' || c.last_name as customer_name
    , o.order_date
    , o.status
    , oi.product_id
    , p.product_name
    , p.category as product_category
    , oi.quantity
    , oi.item_price
    , oi.quantity * oi.item_price as order_amount
from stg_orders o
join stg_order_items oi
    on o.order_id = oi.order_id
join stg_products p
    on oi.product_id = p.product_id
join stg_customers c
    on o.customer_id = c.customer_id