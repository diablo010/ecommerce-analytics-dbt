

with source as (

    select * from {{ source('sales_raw', 'order_items') }}

),

renamed as (

    select
        order_item_id
        , order_id
        , product_id
        , quantity
        , item_price

    from source

)

select * from renamed

