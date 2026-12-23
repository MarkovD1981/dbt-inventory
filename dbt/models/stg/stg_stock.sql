{{ config(materialized='view') }}

select
    stock_id::bigint        as stock_id,
    product_id::bigint      as product_id,
    warehouse_id::bigint    as warehouse_id,
    qty_on_hand::numeric(18,3)    as qty_on_hand,
    qty_reserved::numeric(18,3)   as qty_reserved,
    qty_available::numeric(18,3)  as qty_available,
    _loaded_at::timestamp   as loaded_at
from {{ source('raw_inventory', 'stock') }}
where stock_id is not null
