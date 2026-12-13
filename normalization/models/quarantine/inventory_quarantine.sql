with unpivoted as (
    {{ dbt_utils.unpivot(
        relation=source('raw', 'inventory'),
        cast_to='numeric',
        exclude=['ProductName', '_loaded_at', '_source_sheet'],
        field_name='month',
        value_name='stock',
        quote_identifiers=true
    ) }}
)

select
    lower(trim(u."ProductName")) as product_name,
    p.product_id,
    u.month,
    u.stock,
    concat_ws('; ',
        case when u."ProductName" is null then 'ProductName is null' end,
        case when u."ProductName" is not null and p.product_id is null then 'Product not found' end,
        case when u.stock is null then 'stock is null' end,
        case when u.stock < 0 then 'stock is negative' end
    ) as quarantine_reason
from unpivoted u
left join {{ ref('product') }} p
    on p.product_name = lower(trim(u."ProductName"))
where u."ProductName" is null
    or p.product_id is null
    or u.stock is null
    or u.stock < 0
