with cte_ship_mode as (
    select 
        distinct lower(Trim("ShipMode")) as ship_mode 
    from {{source('raw','shipments')}} 
)
select 
    distinct
    {{ dbt_utils.generate_surrogate_key(['ship_mode']) }} as ship_mode_id,
     ship_mode 
from cte_ship_mode