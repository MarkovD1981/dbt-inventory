select
    purchase_id,
    cost_amount
from {{ ref('fact_purchases') }}
where cost_amount < 0
