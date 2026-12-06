with cte_region as (
    select  
        distinct
        lower(trim("RegionName")) as region_name 
    from {{source('raw','regions')}}

)
select 
    {{ dbt_utils.generate_surrogate_key(['region_name']) }} as region_id,
    region_name 
from cte_region