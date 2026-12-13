select
    s."ShipmentID" as shipment_id,
    s."OrderID" as order_id,
    s."ShipDate" as ship_date,
    s."DeliveryDate" as delivery_date,
    sm.ship_mode_id,
    concat_ws('; ',
        case when s."ShipmentID" is null then 'ShipmentID is null' end,
        case when s."OrderID" is null then 'OrderID is null' end,
        case when sm.ship_mode_id is null then 'ShipMode not found' end,
        case when s."DeliveryDate" < s."ShipDate" then 'DeliveryDate is before ShipDate' end
    ) as quarantine_reason
from {{ source('raw', 'shipments') }} s
left join {{ ref('ship_mode') }} sm
    on lower(trim(s."ShipMode")) = sm.ship_mode
where s."ShipmentID" is null
    or s."OrderID" is null
    or sm.ship_mode_id is null
    or s."DeliveryDate" < s."ShipDate"


