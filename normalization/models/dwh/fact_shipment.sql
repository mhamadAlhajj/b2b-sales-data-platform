select
    shipment_id,
    order_id,
    cast(ship_date as date) as ship_date,
    cast(delivery_date as date) as delivery_date,
    ship_mode_id
from {{ ref('shipment') }}
