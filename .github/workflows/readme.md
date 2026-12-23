# dbt-inventory

Домен склада: staging → core → mart.

## Витрины

- `mart_inventory_stock` — остатки товаров
- `mart_inventory_turnover` — оборачиваемость запасов
- `mart_inventory_out_of_stock` — товары вне наличия

## Быстрый старт (dev)

```bash
cd ~/work/dbt-inventory
cp .env.example .env
make install
make deps
make run
make test
DWH — из ~/work/infra, порт 5440.

Конвенции
stg_<source>_<entity> — staging

fact_<entity> — факты

mart_<domain>_<entity> — витрины

text

---

## 12. Запуск

### 12.1. Права в DWH

```bash
cd ~/work/infra
docker compose -f docker-compose.dev.yaml exec -T postgres \
  psql -U postgres -d dwh -c "GRANT CREATE ON DATABASE dwh TO dbt_inventory;"
docker compose -f docker-compose.dev.yaml exec -T postgres \
  psql -U postgres -d dwh -c "GRANT SELECT ON ALL TABLES IN SCHEMA raw TO dbt_inventory;"
