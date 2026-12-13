select
    s."ShipmentID" as shipment_id,
    s."OrderID" as order_id,
    s."ShipDate" as ship_date,
    s."DeliveryDate" as delivery_date,
    ship.ship_mode_id
from {{ source('raw', 'shipments') }} s
left join {{ ref('ship_mode') }} ship
    on lower(trim(s."ShipMode")) = ship.ship_mode
where s."ShipmentID" is not null
    and s."OrderID" is not null
    and ship.ship_mode_id is not null
    and s."ShipDate" is not null
    and ( s."DeliveryDate" is null or s."DeliveryDate" >= s."ShipDate" )
