--How do monthly sales compare with the targets?
with cte_monthly_sales as (
select
    extract(year from order_date) as year,
    extract(month from order_date) as month,
    sum(total_after_discount) as total_sales
from {{ ref('fact_sales') }}
group by extract(year from order_date) , extract(month from order_date)
) ,
cte_monthly_target_sales as (
    select 
        extract(year from month) as target_year,
        extract(month from month) as target_month,
        cast(target_revenue as numeric) as target_revenue
    from {{ref('fact_sales_target')}}
)

select ms.year , ms.month , ms.total_sales , mts.target_revenue , (ms.total_sales - mts.target_revenue) as difference
from cte_monthly_sales ms 
left join cte_monthly_target_sales mts 
on ms.year = mts.target_year and ms.month = mts.target_month