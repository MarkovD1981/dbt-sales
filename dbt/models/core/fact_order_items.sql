{{ config(materialized='table') }}

select
    oi.order_item_id,
    oi.order_id,
    o.order_date,
    o.customer_id,
    oi.product_id,
    p.category_id,
    oi.unit_id,
    oi.quantity,
    oi.price,
    oi.discount,
    oi.amount,
    oi.weight,
    oi.volume
from {{ ref('stg_order_items') }} oi
left join {{ ref('stg_orders') }} o on oi.order_id = o.order_id
left join {{ ref('stg_products') }} p on oi.product_id = p.product_id
