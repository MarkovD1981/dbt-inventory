{{ config(materialized='table') }}

select
    pu.purchase_id,
    pu.supplier_id,
    pu.product_id,
    p.name                      as product_name,
    pu.quantity,
    pu.cost_amount,
    pu.purchase_date
from {{ ref('stg_purchases') }} pu
left join {{ ref('stg_products') }} p on pu.product_id = p.product_id
