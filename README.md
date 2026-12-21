~/work/dbt-sales/
├── .git/
├── .github/
│   └── workflows/
│       └── ci.yml
├── dbt/
│   ├── dbt_project.yml
│   ├── packages.yml
│   ├── profiles.yml
│   └── models/
│       ├── sources.yml
│       ├── stg/
│       │   ├── stg_orders.sql
│       │   ├── stg_order_items.sql
│       │   └── schema.yml
│       ├── core/
│       │   ├── dim_customers.sql
│       │   ├── dim_products.sql
│       │   ├── dim_dates.sql
│       │   ├── fact_orders.sql
│       │   ├── fact_order_items.sql
│       │   └── schema.yml
│       └── mart/
│           ├── mart_sales_orders.sql
│           ├── mart_sales_revenue_daily.sql
│           └── schema.yml
├── tests/
│   ├── __init__.py
│   └── conftest.py
├── .sqlfluff
├── .ruff.toml
├── requirements-dev.txt
├── Makefile
├── .env.example
├── .gitignore
└── readme.md
