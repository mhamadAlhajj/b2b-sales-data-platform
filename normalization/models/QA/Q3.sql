--How fast do orders get shipped and delivered, by shipping method and region?
with cte_ship_mode as (
    select *
    from {{ref('fact_shipment')}}
),
distinct_order as (
    select distinct order_id ,order_date, ship_to_city_id 
    from {{ref('fact_sales')}}
),
join_to_get_region as (
    select cte.* ,fs.order_date , r.region_name
    from cte_ship_mode  cte 
    inner join distinct_order fs 
    on fs.order_id = cte.order_id
    inner join {{ref('dim_city')}} c 
    on c.city_id = fs.ship_to_city_id
    inner join  {{ref('dim_region')}} r 
    on r.region_id = c.region_id
),
select sm.ship_mode ,sh.region_name, count(*) as shipments, round(avg(ship_date::date - order_date::date),2) as avg_days_to_ship , round(avg(delivery_date::date - ship_date::date),2) as avg_days_to_deliver
from join_to_get_region sh 
inner join {{ref('dim_ship_mode')}} sm 
on sm.ship_mode_id = sh.ship_mode_id
group by sm.ship_mode , sh.region_name
order by ship_mode, region_name

