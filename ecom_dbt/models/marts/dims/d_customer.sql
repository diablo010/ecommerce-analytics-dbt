with stg_customers as (

    select * from {{ ref('stg_customers') }}
  
)

select
        customer_id
        , first_name
        , last_name
        , first_name || ' ' || last_name as customer_name
        , email
        , signup_date
        , city
        , state
        , current_timestamp() as elt_dt_insert
    from stg_customers