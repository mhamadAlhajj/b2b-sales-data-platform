-- Can we deliver each product to each region, and from which suppliers?
with all_product_region  as (
    select product_id , product_name , region_id , region_name 
    from {{ref('dim_product')}} 
    cross join {{ref('dim_region')}}
)
select sr.product_name , sr.region_name , (case when count(s.supplier_id) = 0 then 'No' else 'Yes' end ) as can_deliver , string_agg(distinct s.supplier_name , ', ' order by s.supplier_name ) as suppliers ,count(distinct s.supplier_id) as supplier_count
from all_product_region sr 
left join {{ref('bridge_supply_route')}} bsr 
on bsr.product_id = sr.product_id and bsr.region_id = sr.region_id
left join {{ref('dim_supplier')}} s 
on s.supplier_id = bsr.supplier_id
group by sr.product_id , sr.product_name , sr.region_id , sr.region_name
order by sr.product_name, sr.region_name
