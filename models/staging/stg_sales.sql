{{
    config(
        materialized = 'table',
        schema = 'staging_layer'
    )
}}

select
    customer_id,
    customer_name,
    email,
    product_id,
    product_name,
    category,
    purchase_date
from {{ source('amaris_task_raw_layer', 'sales_raw') }}
