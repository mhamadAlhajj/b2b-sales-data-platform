select 
    {{ dbt_utils.generate_surrogate_key(['"RegionName"']) }} as region_id,
    lower(trim("RegionName")) as region_name 
from {{source('raw','regions')}}