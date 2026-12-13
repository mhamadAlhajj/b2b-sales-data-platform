select
    city_id,
    city_name,
    r.region_id
from {{ ref('city') }} c
inner join {{ ref('region') }} r
    on r.region_id = c.region_id
