-- Проверка: сумма позиций заказа <= total_amount заказа
select
    o.order_id,
    o.total_amount,
    sum(oi.amount) as items_amount
from {{ ref('stg_orders') }} o
join {{ ref('stg_order_items') }} oi on o.order_id = oi.order_id
group by 1, 2
having sum(oi.amount) > o.total_amount
