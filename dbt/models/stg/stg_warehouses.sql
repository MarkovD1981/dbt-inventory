{{ config(materialized='view') }}

select
    warehouse_id::bigint    as warehouse_id,
    name::text              as name,
    region_id::bigint       as region_id,
    address::text           as address,
    is_active::boolean      as is_active,
    _loaded_at::timestamp   as loaded_at
from {{ source('raw_inventory', 'warehouses') }}
where warehouse_id is not null
