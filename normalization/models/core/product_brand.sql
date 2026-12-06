with cte_brand as (
    select distinct
        lower(coalesce("Brand" , 'unknown')) as brand 
    from {{source('raw' , 'products')}}
)
select
    {{ dbt_utils.generate_surrogate_key(['brand']) }} as brand_id,
    brand 
from cte_brand
