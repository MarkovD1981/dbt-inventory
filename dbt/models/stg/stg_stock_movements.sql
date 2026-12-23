{{ config(materialized='view') }}

select
    movement_id::bigint     as movement_id,
    product_id::bigint      as product_id,
    warehouse_id::bigint    as warehouse_id,
    movement_date::timestamp as movement_date,
    movement_type::text     as movement_type,
    quantity::numeric(18,3) as quantity,
    _loaded_at::timestamp   as loaded_at
from {{ source('raw_inventory', 'stock_movements') }}
where movement_id is not null
