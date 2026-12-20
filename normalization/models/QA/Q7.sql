-- Did the marketing campaigns pay off?
with campaign_spending as (
    select campaign_id,
           sum(spend) as total_spend
    from {{ ref('fact_daily_campaign_information') }}
    group by campaign_id
),
campaign_spending_with_date as (
    select cs.campaign_id,
           cs.total_spend,
           c.campaign_name
    from campaign_spending cs
    inner join {{ ref('dim_campaign') }} c
        on cs.campaign_id = c.campaign_id
),
campaign_sales as (
    select bc.campaign_id,
           count(fs.line_id)               as sales_lines,
           sum(fs.total_after_discount)    as total_sales,
           sum(fs.quantity * fs.unit_cost) as cost
    from {{ ref('bridge_campaign_skus') }} bc
    inner join {{ ref('dim_campaign') }} c
        on c.campaign_id = bc.campaign_id
    inner join {{ ref('fact_sales') }} fs
        on fs.product_id = bc.promoted_skus
       and fs.order_date::date between c.start_date::date and c.end_date::date
    group by bc.campaign_id
)
select c.campaign_id,
       c.campaign_name,
       coalesce(cs.sales_lines, 0)                         as sales_lines,
       coalesce(cs.total_sales, 0)                         as total_sales,
       coalesce(cs.cost, 0)                                as cost,
       coalesce(cs.total_sales, 0) - coalesce(cs.cost, 0)  as profit,
       c.total_spend                                       as campaign_spend,
       round(((coalesce(cs.total_sales, 0) - coalesce(cs.cost, 0) - c.total_spend)
              / nullif(c.total_spend, 0))::numeric, 2)     as roi
from campaign_spending_with_date c
left join campaign_sales cs
    on cs.campaign_id = c.campaign_id
order by c.campaign_id