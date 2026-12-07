select 
    city_id , city_name , region_name
from {{ref('city')}} c 
inner join {{ref('region')}} r 
on r.region_id = c.region_id