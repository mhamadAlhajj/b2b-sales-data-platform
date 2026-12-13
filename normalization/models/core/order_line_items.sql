with cte_order_line_items as (
    select
        o."LineID" as line_id,
        o."OrderID" as order_id,
        p.product_id,
        cast(o."Quantity" as int) as quantity,
        cast(o."UnitPrice" as numeric) as unit_price,
        cast(o."UnitCost" as numeric) as unit_cost,
        cast(o."DiscountPct" as numeric) as discount_pct
    from {{ source('raw', 'order_line_items') }} o
    left join {{ ref('product') }} p
        on p.product_name = lower(trim(o."ProductName"))
)

select *
from cte_order_line_items
where line_id is not null
    and product_id is not null
