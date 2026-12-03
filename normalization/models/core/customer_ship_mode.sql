select  cast("CustomerID" as integer) as customer_id , "PreferredShipMode" as preferred_ship_mode
from {{source('raw' , 'customer_preferences')}}
where "CustomerID" is not null