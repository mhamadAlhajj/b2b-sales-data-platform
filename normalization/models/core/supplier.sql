with cte_supplier as (
    select distinct
        lower(trim("Supplier")) as supplier_name
    from {{ source('raw', 'supply_routes') }}
)

select
    {{ dbt_utils.generate_surrogate_key(['supplier_name']) }} as supplier_id,
    supplier_name
from cte_supplier
