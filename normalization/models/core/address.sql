select
    a."AddressID" as address_id,
    a."Street" as street,
    c.city_id
from {{ source('raw', 'address') }} a
inner join {{ ref('city') }} c
    on c.city_name = lower(trim(a."CityName"))
