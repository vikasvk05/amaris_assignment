select distinct
    md5(product_id) as product_hk,
    product_id,
    current_timestamp as load_date,
    'RAW_SALES' as record_source
from {{ ref('stg_sales') }}
where product_id is not null