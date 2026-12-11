{% snapshot customer_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='customer_id',
        strategy='check',
        check_cols=[
            'email',
            'city',
            'state'
        ],
        tags=['snapshot', 'customer_snapshot'])
}}

SELECT
    customer_id,
    first_name,
    last_name,
    first_name || ' ' || last_name AS customer_name,
    email,
    signup_date,
    city,
    state

FROM {{ ref('stg_customers') }}

{% endsnapshot %}