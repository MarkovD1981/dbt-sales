{{ config(materialized='view') }}

select
    order_item_id::bigint        as order_item_id,
    order_id::bigint             as order_id,
    product_id::bigint           as product_id,
    quantity::numeric(18,3)      as quantity,
    unit_id::bigint              as unit_id,
    price::numeric(18,2)         as price,
    discount::numeric(18,2)      as discount,
    amount::numeric(18,2)        as amount,
    weight::numeric(18,3)        as weight,
    volume::numeric(18,3)        as volume,
    _loaded_at::timestamp        as loaded_at
from {{ source('raw_sales', 'order_items') }}
where order_item_id is not null
