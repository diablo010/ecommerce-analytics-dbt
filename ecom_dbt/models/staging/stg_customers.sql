

with source as (

    select * from {{ source('sales_raw', 'customers') }}

),

renamed as (

    select
        customer_id
        , first_name
        , last_name
        , email
        , signup_date
        , city
        , state

    from source

)

select * from renamed

