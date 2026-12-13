select
    s."UserEmail" as user_email,
    lower(trim(s."Region")) as region_name,
    concat_ws('; ',
        case when s."UserEmail" is null then 'UserEmail is null' end,
        case when r.region_id is null then 'Region not found' end
    ) as quarantine_reason
from {{ source('raw', 'security') }} s
left join {{ ref('region') }} r
    on lower(trim(s."Region")) = r.region_name
where s."UserEmail" is null
    or r.region_id is null
