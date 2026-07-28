select
    md5(customer_id) as customer_hk,
    customer_name,
    email,
    current_timestamp as load_date,
    md5(customer_name || email) as hash_diff
from {{ ref('stg_sales') }}