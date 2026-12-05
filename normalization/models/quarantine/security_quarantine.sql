select
    s."UserEmail" as user_email,
    lower(trim(s."Region")) as region_name
from {{source('raw' , 'security')}} s
left join {{ref('region')}} r
on lower(trim(s."Region")) = r.region_name
where s."UserEmail" is null
   or r.region_id is null
