

with source as (

    select * from {{ source('sales_raw', 'customers') }}

),

renamed as (

    select
        customer_id
        , INITCAP(first_name) as first_name
        , INITCAP(last_name) as last_name
        , email
        , signup_date
        , city
        , state

    from source

)

select * from renamed

