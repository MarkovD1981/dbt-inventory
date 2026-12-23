{{ config(materialized='table') }}

select
    m.movement_id,
    m.product_id,
    p.name                      as product_name,
    m.warehouse_id,
    w.name                      as warehouse_name,
    m.movement_date,
    m.movement_type,
    m.quantity,
    case
        when m.movement_type = 'in' then m.quantity
        when m.movement_type in ('out', 'writeoff') then -m.quantity
        else 0
    end                         as signed_quantity
from {{ ref('stg_stock_movements') }} m
left join {{ ref('stg_products') }} p on m.product_id = p.product_id
left join {{ ref('stg_warehouses') }} w on m.warehouse_id = w.warehouse_id
