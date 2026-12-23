{{ config(materialized='table') }}

select
    o.order_id,
    o.customer_id,
    o.order_date,
    o.status,
    o.channel_id,
    o.store_id,
    o.total_amount,
    o.currency,
    count(oi.order_item_id)        as items_count,
    sum(oi.quantity)               as total_quantity,
    sum(oi.amount)                 as items_amount
from {{ ref('stg_orders') }} o
left join {{ ref('stg_order_items') }} oi on o.order_id = oi.order_id
group by 1,2,3,4,5,6,7,8
