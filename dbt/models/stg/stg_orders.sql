{{ config(materialized='view') }}

select
    order_id::bigint            as order_id,
    customer_id::bigint         as customer_id,
    order_date::timestamp       as order_date,
    status::text                as status,
    channel_id::bigint          as channel_id,
    store_id::bigint            as store_id,
    total_amount::numeric(18,2) as total_amount,
    currency::text              as currency,
    _loaded_at::timestamp       as loaded_at
from {{ source('raw_sales', 'orders') }}
where order_id is not null
