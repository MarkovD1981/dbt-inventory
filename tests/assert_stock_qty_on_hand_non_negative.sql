select
    stock_id,
    qty_on_hand
from {{ ref('fact_product_stock') }}
where qty_on_hand < 0
