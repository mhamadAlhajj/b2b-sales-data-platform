-- Which customers drive the business?
with calculate_profit as (
    select c.customer_id,
        c.customer_name,
        sum(s.total_after_discount)                             as total_sales_per_customer,
        sum(sum(s.total_after_discount)) over ()                as total_sales,
        sum(s.total_cost)                                       as total_cost_per_customer,
        sum(s.total_after_discount - s.total_cost)              as profit_per_customer,
        sum(sum(s.total_after_discount - s.total_cost)) over () as total_profit
    from {{ ref('fact_sales') }} s
    left join {{ ref('dim_customer') }} c
        on c.customer_id = s.customer_id
    group by c.customer_id, c.customer_name
)
select *,
       round(total_sales_per_customer / total_sales * 100, 2) as pct_of_sales,
       round(profit_per_customer / total_profit * 100, 2)     as pct_of_profit
from calculate_profit
order by profit_per_customer desc