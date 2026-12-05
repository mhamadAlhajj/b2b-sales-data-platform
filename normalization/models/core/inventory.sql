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
    "ProductName" as product_name,
    month,
    stock
from unpivoted
where stock is not null
and "ProductName" is not null
and stock >= 0

