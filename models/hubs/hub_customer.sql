select distinct
    md5(customer_id) as customer_hk,
    customer_id,
    current_timestamp as load_date,
    'RAW_SALES' as record_source
from {{ ref('stg_sales') }}
where customer_id is not null