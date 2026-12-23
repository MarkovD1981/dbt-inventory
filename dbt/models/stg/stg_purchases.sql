{{ config(materialized='view') }}

select
    purchase_id::bigint     as purchase_id,
    supplier_id::bigint     as supplier_id,
    product_id::bigint      as product_id,
    quantity::numeric(18,3) as quantity,
    cost_amount::numeric(18,2) as cost_amount,
    purchase_date::timestamp as purchase_date,
    _loaded_at::timestamp   as loaded_at
from {{ source('raw_inventory', 'purchases') }}
where purchase_id is not null
