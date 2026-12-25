-- Проверка: amount = price * quantity (без учёта скидки — скидка в discount)
select
    order_item_id,
    quantity,
    price,
    amount
from {{ ref('stg_order_items') }}
where round(amount, 2) != round(quantity * price, 2)
