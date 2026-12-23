-- Do we hold enough stock for the products we sell?
with stock as (
    select product_id, stock
    from (
        select product_id, stock,
            row_number() over (partition by product_id order by date desc) as rn
        from {{ ref('fact_inventory') }}
    ) t
    where rn = 1
),
average_sales as (
    select product_id,
        round(sum(quantity) / 12.0, 2) as avg_sales
    from {{ ref('fact_sales') }}
    where order_date >= '2025-01-01' and order_date < '2026-01-01'
    group by product_id
)
select s.product_id,
    s.stock,
    coalesce(p.avg_sales, 0) as avg_monthly_sales,
    round(s.stock / nullif(p.avg_sales, 0), 1) as months_of_cover,
    case when p.avg_sales is null then 'no sales'
        when s.stock / p.avg_sales < 1 then 'too low'
        when s.stock / p.avg_sales <= 6 then 'enough'
        else 'too much' end as stock_status
from stock s
left join average_sales p on p.product_id = s.product_id
order by months_of_cover