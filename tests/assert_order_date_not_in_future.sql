-- Проверка: дата заказа не в будущем
select
    order_id,
    order_date
from {{ ref('stg_orders') }}
where order_date > now()
