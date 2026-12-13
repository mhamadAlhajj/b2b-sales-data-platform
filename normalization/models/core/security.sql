select
    s."UserEmail" as user_email,
    r.region_id
from {{ source('raw', 'security') }} s
inner join {{ ref('region') }} r
    on lower(trim(s."Region")) = r.region_name
where s."UserEmail" is not null
    and r.region_id is not null
