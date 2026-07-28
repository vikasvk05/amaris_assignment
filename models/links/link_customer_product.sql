select distinct
    md5(customer_id || product_id) as link_hk,
    md5(customer_id) as customer_hk,
    md5(product_id) as product_hk,
    current_timestamp as load_date,
    'RAW_SALES' as record_source
from {{ ref('stg_sales') }}