

with source as (

    select * from {{ source('sales_raw', 'products') }}

),

renamed as (

    select
        product_id
        , product_name
        , category
        , price

    from source

)

select * from renamed

