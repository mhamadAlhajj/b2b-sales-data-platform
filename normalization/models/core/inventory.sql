with unpivoted as (
    {{ dbt_utils.unpivot(
        relation=source('raw', 'inventory'),
        cast_to='numeric',
        exclude=['ProductName', '_loaded_at', '_source_sheet'],
        field_name='month',
        value_name='stock',
        quote_identifiers=true
    ) }}
),

cte_lower_product as (
    select
        lower(trim("ProductName")) as product_name,
        month,
        stock
    from unpivoted
    where stock is not null
        and "ProductName" is not null
        and stock >= 0
)

select
    p.product_id,
    to_date(cte.month, 'YYYY-MM') as month,
    cte.stock
from cte_lower_product cte
left join {{ ref('product') }} p
    on p.product_name = cte.product_name
where p.product_id is not null
