{{ config(materialized='table') }}

select
    o.order_date::date        as date_id,
    d.year,
    d.month,
    d.year_month,
    count(distinct o.order_id) as orders_count,
    count(distinct o.customer_id) as customers_count,
    sum(o.total_amount)       as revenue,
    avg(o.total_amount)       as avg_order_value
from {{ ref('fact_orders') }} o
left join {{ ref('dbt_shared', 'dim_dates') }} d on o.order_date::date = d.date_id
where o.status not in ('cancelled', 'returned')
group by 1,2,3,4

