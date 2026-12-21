# dbt-sales

Домен продаж: staging → core → mart для стройматериалов.

## Структура

- `dbt/models/stg/` — очистка (`stg_*`)
- `dbt/models/core/` — звёздная схема (`dim_*`, `fact_*`)
- `dbt/models/mart/` — витрины (`mart_sales_*`)

## Быстрый старт (dev)

```bash
cd ~/work/dbt-sales
cp .env.example .env
make install
source .venv/bin/activate
make deps
make run
make test
# dbt-sales

Домен продаж: staging → core → mart для стройматериалов.

## Структура

- `dbt/models/stg/` — очистка (`stg_*`)
- `dbt/models/core/` — звёздная схема (`dim_*`, `fact_*`)
- `dbt/models/mart/` — витрины (`mart_sales_*`)

## Быстрый старт (dev)

```bash
cd ~/work/dbt-sales
cp .env.example .env
make install
source .venv/bin/activate
make deps
make run
make test
DWH — из ~/work/infra (docker compose -f docker-compose.dev.yaml up -d), порт 5440.

Конвенции
stg_<source>_<entity> — staging

dim_<entity> — измерения

fact_<entity> — факты

mart_<domain>_<entity> — витрины

Схемы: stg_sales, core_sales, mart_sales

text

---

## 8. Запуск

```bash
cd ~/work/dbt-sales

# 1. .env
cp .env.example .env

# 2. venv + зависимости
make install
source .venv/bin/activate

# 3. dbt deps
make deps

# 4. Создать raw.* таблицы в DWH (если ещё нет)
cd ~/work/infra
docker compose -f docker-compose.dev.yaml exec -T postgres \
  psql -U postgres -d dwh <<'EOF'
create table if not exists raw.orders (
  order_id bigint, customer_id bigint, order_date timestamp, status text,
  channel_id bigint, store_id bigint, total_amount numeric(18,2), currency text, _loaded_at timestamp
);
create table if not exists raw.order_items (
  order_item_id bigint, order_id bigint, product_id bigint, quantity numeric(18,3),
  unit_id bigint, price numeric(18,2), discount numeric(18,2), amount numeric(18,2),
  weight numeric(18,3), volume numeric(18,3), _loaded_at timestamp
);
create table if not exists raw.customers (
  customer_id bigint, customer_type text, name text, inn text, kpp text,
  phone text, email text, created_at timestamp, _loaded_at timestamp
);
create table if not exists raw.products (
  product_id bigint, sku text, name text, brand_id bigint, category_id bigint,
  unit_id bigint, weight numeric(18,3), volume numeric(18,3), is_active boolean, _loaded_at timestamp
);
create table if not exists raw.categories (
  category_id bigint, parent_id bigint, name text, _loaded_at timestamp
);
create table if not exists raw.units (
  unit_id bigint, code text, name text, conversion_factor numeric(18,3), _loaded_at timestamp
);
EOF

# 5. Вставить тестовые данные
docker compose -f docker-compose.dev.yaml exec -T postgres \
  psql -U postgres -d dwh <<'EOF'
insert into raw.units values (1, 'шт', 'штука', 1, now()), (2, 'м3', 'кубометр', 1, now());
insert into raw.categories values (1, null, 'Сухие смеси', now()), (2, null, 'Кирпич', now());
insert into raw.products values
  (1, 'SKU-001', 'Цемент М500 50кг', 1, 1, 1, 50, 0.05, true, now()),
  (2, 'SKU-002', 'Кирпич красный', 1, 2, 1, 3.5, 0.001, true, now());
insert into raw.customers values
  (1, 'b2b', 'ООО Стройка', '7700000001', '770001001', '+79990000001', 'b2b@example.com', now(), now()),
  (2, 'retail', 'Иван Иванов', null, null, '+79990000002', 'ivan@example.com', now(), now());
insert into raw.orders values
  (1, 1, now(), 'paid', 1, 1, 10000, 'RUB', now()),
  (2, 2, now(), 'delivered', 1, 1, 5000, 'RUB', now());
insert into raw.order_items values
  (1, 1, 1, 100, 1, 100, 0, 10000, 5000, 5, now()),
  (2, 2, 2, 1000, 1, 5, 0, 5000, 3500, 1, now());
EOF

# 6. Запустить dbt
cd ~/work/dbt-sales
source .venv/bin/activate
make run
make test
