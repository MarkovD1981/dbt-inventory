{{ config(materialized='table') }}

select
    s.stock_id,
    s.product_id,
    p.sku                       as product_sku,
    p.name                      as product_name,
    s.warehouse_id,
    w.name                      as warehouse_name,
    s.qty_on_hand,
    s.qty_reserved,
    s.qty_available,
    s.loaded_at
from {{ ref('stg_stock') }} s
left join {{ ref('stg_products') }} p on s.product_id = p.product_id
left join {{ ref('stg_warehouses') }} w on s.warehouse_id = w.warehouse_id
