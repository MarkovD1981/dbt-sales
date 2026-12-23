{{ config(materialized='table') }}

select
    o.order_id,
    o.order_date,
    d.year,
    d.month,
    d.year_month,
    o.customer_id,
    c.name as customer_name,
    c.customer_type,
    o.channel_id,
    o.store_id,
    o.status,
    o.total_amount,
    o.items_count,
    o.total_quantity,
    o.currency
from {{ ref('fact_orders') }} o
left join {{ ref('dbt_shared', 'dim_customers') }} c on o.customer_id = c.customer_id
left join {{ ref('dbt_shared', 'dim_dates') }} d on o.order_date::date = d.date_id
