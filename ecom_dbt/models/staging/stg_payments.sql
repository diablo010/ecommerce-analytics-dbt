

with source as (

    select * from {{ source('sales_raw', 'payments') }}

),

renamed as (

    select
        payment_id
        , order_id
        , payment_method
        , amount
        , payment_date

    from source

)

select * from renamed

