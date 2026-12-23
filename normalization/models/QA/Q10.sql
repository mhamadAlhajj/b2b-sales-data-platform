-- Which regions drive the business?
with calculate_profit as (
    select r.region_id,
        r.region_name,
        sum(s.total_after_discount)                             as total_sales_per_region,
        sum(sum(s.total_after_discount)) over ()                as total_sales,
        sum(s.total_cost)                                       as total_cost_per_region,
        sum(s.total_after_discount - s.total_cost)              as profit_per_region,
        sum(sum(s.total_after_discount - s.total_cost)) over () as total_profit
    from {{ ref('fact_sales') }} s
    left join {{ref('dim_city')}} c 
        on c.city_id = s.city_id 
    left join {{ ref('dim_region') }} r
        on r.region_id = c.region_id
    group by r.region_id, r.region_name
)
select *,
       round(total_sales_per_region / total_sales * 100, 2) as pct_of_sales,
       round(profit_per_region / total_profit * 100, 2)     as pct_of_profit
from calculate_profit
order by profit_per_region desc