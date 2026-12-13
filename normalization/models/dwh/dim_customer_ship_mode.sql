select
    csm.customer_id,
    sm.ship_mode
from {{ ref('customer_ship_mode') }} csm
inner join {{ ref('ship_mode') }} sm
    on sm.ship_mode_id = csm.ship_mode_id
