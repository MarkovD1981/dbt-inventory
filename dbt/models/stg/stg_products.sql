{{ config(materialized='view') }}

select
    product_id::bigint      as product_id,
    sku::text               as sku,
    name::text              as name,
    brand_id::bigint as brand_id,
    category_id::bigint     as category_id,
    unit_id::bigint         as unit_id,
    weight::numeric(18,3)   as weight,
    volume::numeric(18,3)   as volume,
    is_active::boolean      as is_active,
    _loaded_at::timestamp   as loaded_at
from {{ source('raw_inventory', 'products') }}
where product_id is not null
