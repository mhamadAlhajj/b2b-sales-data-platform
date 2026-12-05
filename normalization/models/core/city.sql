with cte_cities as (
select 
    distinct
    lower(Trim(c."CityName")) as city_name , 
    r.region_id 
from {{source('raw','cities')}} c 
inner join {{ref('region')}} r
on r.region_name = lower(Trim(c."RegionName"))
where Trim("CityName") is not null and  Trim("RegionName") is not null
)
select   
    {{ dbt_utils.generate_surrogate_key(['"city_name"', '"region_id"']) }} as city_id,
    city_name ,
    region_id
from cte_cities
