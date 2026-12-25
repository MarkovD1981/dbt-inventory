select
    stock_id,
    qty_on_hand,
    qty_available
from {{ ref('fact_product_stock') }}
where qty_available > qty_on_hand
