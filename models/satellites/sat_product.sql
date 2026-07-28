select
    md5(product_id) as product_hk,
    product_name,
    category,
    current_timestamp as load_date,
    md5(product_name || category) as hash_diff
from {{ ref('stg_sales') }}