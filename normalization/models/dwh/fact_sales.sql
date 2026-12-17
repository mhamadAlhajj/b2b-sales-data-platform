with cte_order_line as (
    select
        line_id,
        order_id,
        product_id,
        quantity,
        unit_price,
        unit_cost,
        discount_pct,
        (quantity * unit_price) as total_before_discount,
        (quantity * unit_cost) as total_cost
    from {{ ref('order_line_items') }}
),

cte_with_discount as (
    select
        *,
        total_before_discount - (total_before_discount * discount_pct) as total_after_discount
    from cte_order_line
),

cte_join_with_order as (
    select
        cd.*,
        o.customer_id,
        o.city_id,
        o.ship_to_city_id,
        o.bill_to_city_id,
        cast(o.order_date as date) as order_date,
        o.order_channel,
        o.status,
        o.priority
    from cte_with_discount cd
    inner join {{ ref('order') }} o
        on o.order_id = cd.order_id
)

select *
from cte_join_with_order
