{{
config(
    materialized='incremental'
    , incremental_strategy='merge'
    , unique_key='order_id'
    , tags=['fact', 'sales', 'incremental']
) 
}}

with d_date as (

    select * from {{ ref('d_date') }}
  
),

int_order_details as (

    select * from {{ ref('int_order_details') }}
  
)

select 
    i.order_id
    , i.customer_id
    , i.product_id
    , i.order_date
    , i.quantity
    , i.item_price
    , i.order_amount
    , d.week_of_year
    , d.month_number
    , d.month_name
    , d.quarter_number
    , d.quarter_name
    , d.year_number
from int_order_details i
join d_date d
    on i.order_date = d.calendar_date