select
    s."ShipmentID" as shipment_id,
    s."OrderID" as order_id,
    s."ShipDate" as ship_date,
    s."DeliveryDate" as delivery_date,
    sm.ship_mode_id
from {{source('raw','shipments')}} s
left join {{ref('ship_mode')}} sm
on lower(trim(s."ShipMode")) = sm.ship_mode
where s."ShipmentID" is null
   or s."OrderID" is null
   or sm.ship_mode_id is null
   or s."ShipDate" is null
   or s."DeliveryDate" is null
   or s."DeliveryDate" < s."ShipDate"
