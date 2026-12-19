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
    total_sales - total_cost as profit 
from sales_per_product sp 
order by profit desc