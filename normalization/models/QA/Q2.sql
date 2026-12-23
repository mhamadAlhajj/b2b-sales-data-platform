--Which product categories are the most profitable?
with sales_per_product as (
    select p.category, sum(total_after_discount) as total_sales , sum(total_cost) as total_cost 
    from {{ref('fact_sales')}} sp 
    inner join {{ref('dim_product')}} p 
    on sp.product_id = p.product_id
    group by p.category
)
select 
    *, 
    total_sales - total_cost as profit,
    round(100.0 * (total_sales - total_cost) / nullif(total_sales, 0), 2) as profit_margin_pct,
    round(100.0 * (total_sales - total_cost) / nullif(sum(total_sales - total_cost) over(), 0), 2) as pct_of_total_profit
from sales_per_product sp
order by profit desc