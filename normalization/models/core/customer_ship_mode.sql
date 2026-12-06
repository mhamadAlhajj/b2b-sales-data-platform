select 
    distinct
    cast(c."CustomerID" as integer) as customer_id , 
    ship.ship_mode_id 
from {{source('raw' , 'customer_preferences')}} c
left join {{ref('ship_mode')}} ship 
on lower(Trim(c."PreferredShipMode")) = ship.ship_mode
where "CustomerID" is not null