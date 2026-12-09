with stg_customers as (

    select * from {{ ref('stg_customers') }}
  
),

stg_order_items as (

    select * from {{ ref('stg_order_items') }}
  
),

stg_orders as (

    select * from {{ ref('stg_orders') }}
  
)

select 
    c.customer_id
    , c.first_name || ' ' || c.last_name as customer_name
    , count(distinct o.order_id) as total_orders
    , sum(oi.quantity * oi.item_price) as total_spent
    , avg(oi.quantity * oi.item_price) as avg_order_value
from stg_customers c
join stg_orders o
    on c.customer_id = o.customer_id
join stg_order_items oi
    on o.order_id = oi.order_id
group by c.customer_id, c.first_name || ' ' || c.last_name