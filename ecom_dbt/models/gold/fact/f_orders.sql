{{
config(
    tags=['fact', 'orders']
) 
}}
with int_order_details as (

    select * from {{ ref('int_order_details')}}
  
)

select 
    order_id
    , customer_id
    , customer_name
    , order_date
    , status
    , product_id
    , product_name
    , product_category
    , quantity
    , item_price
    , order_amount
    , {{ audit_columns() }}
from int_order_details