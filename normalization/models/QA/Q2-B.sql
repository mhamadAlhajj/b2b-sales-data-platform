--Which customer segments are the most profitable?
with sales_per_segment as (
    select c.segment, sum(total_after_discount) as total_sales , sum(total_cost) as total_cost 
    from {{ref('fact_sales')}} sp 
    inner join {{ref('dim_customer')}} c
    on sp.customer_id = c.customer_id
    group by c.segment
)
select 
    *,
    total_sales - total_cost as profit 
from sales_per_segment  
