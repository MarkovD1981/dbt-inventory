{{ config(materialized='table') }}

with movements as (
    select
        product_id,
        warehouse_id,
        sum(case when movement_type = 'in' then quantity else 0 end) as qty_in,
        sum(case when movement_type in ('out', 'writeoff') then quantity else 0 end) as qty_out
    from {{ ref('fact_stock_movements') }}
    group by 1, 2
),

stock as (
    select
        product_id,
        warehouse_id,
        qty_on_hand
    from {{ ref('fact_product_stock') }}
)

select
    s.product_id,
    s.warehouse_id,
    s.qty_on_hand,
    coalesce(m.qty_in, 0)  as qty_in,
    coalesce(m.qty_out, 0) as qty_out,
    case
        when coalesce(m.qty_out, 0) > 0
        then round(s.qty_on_hand / m.qty_out, 2)
        else null
    end                    as turnover_ratio
from stock s
left join movements m on s.product_id = m.product_id and s.warehouse_id = m.warehouse_id
