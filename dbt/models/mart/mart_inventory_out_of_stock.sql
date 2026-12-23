{{ config(materialized='table') }}

select
    product_id,
    product_sku,
    product_name,
    warehouse_id,
    warehouse_name,
    qty_on_hand,
    qty_available
from {{ ref('fact_product_stock') }}
where qty_available <= 0
