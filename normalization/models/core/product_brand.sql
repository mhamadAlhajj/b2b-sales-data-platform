select distinct
    {{ dbt_utils.generate_surrogate_key(['"Brand"']) }} as brand_id,
    lower(coalesce("Brand" , 'unknown')) as brand 
from {{source('raw' , 'products')}}
