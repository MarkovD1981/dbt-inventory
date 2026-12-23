{{ config(materialized='table') }}

select
    product_id,
    product_sku,
    product_name,
    warehouse_id,
    warehouse_name,
    qty_on_hand,
    qty_reserved,
    qty_available,
    current_date as calc_date
from {{ ref('fact_product_stock') }}
