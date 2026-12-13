select
    s.supplier_id,
    sr."ProductCode" as product_id,
    r.region_id
from {{ source('raw', 'supply_routes') }} sr
inner join {{ ref('supplier') }} s
    on lower(trim(sr."Supplier")) = s.supplier_name
inner join {{ ref('region') }} r
    on r.region_name = lower(trim(sr."RegionName"))
where s.supplier_id is not null
    and sr."ProductCode" is not null
    and r.region_id is not null
