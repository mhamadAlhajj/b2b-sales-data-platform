with cte_cities as (
    select distinct
        lower(trim(c."CityName")) as city_name,
        r.region_id
    from {{ source('raw', 'cities') }} c
    inner join {{ ref('region') }} r
        on r.region_name = lower(trim(c."RegionName"))
    where trim("CityName") is not null
        and trim("RegionName") is not null
)

select
    {{ dbt_utils.generate_surrogate_key(['"city_name"', '"region_id"']) }} as city_id,
    city_name,
    region_id
from cte_cities
