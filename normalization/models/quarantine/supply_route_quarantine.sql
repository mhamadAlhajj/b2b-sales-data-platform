select
    s.supplier_id,
    sr."ProductCode" as product_id,
    lower(trim(sr."RegionName")) as region_name
from {{source('raw','supply_routes')}} sr
left join {{ref('supplier')}} s
on lower(trim(sr."Supplier")) = s.supplier_name
left join {{ref('region')}} r
on r.region_name = lower(trim(sr."RegionName"))
where s.supplier_id is null
   or sr."ProductCode" is null
   or r.region_id is null
