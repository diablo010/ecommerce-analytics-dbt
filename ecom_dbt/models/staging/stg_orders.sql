

with source as (

    select * from {{ source('sales_raw', 'orders') }}

),

renamed as (

    select
        order_id
        , customer_id
        , order_date
        , INITCAP(trim(status)) as status

    from source

)

select * from renamed

