select
    p."ProductCode" as product_id,
    lower(trim(p."ProductName")) as product_name,
    b.brand_id,
    s.sub_category_id,
    p."UnitPrice" as unit_price,
    su.supplier_id,
    concat_ws('; ',
        case when p."ProductCode" is null then 'ProductCode is null' end,
        case when p."ProductName" is null then 'ProductName is null' end,
        case when b.brand_id is null then 'Brand not found' end,
        case when s.sub_category_id is null then 'SubcategoryName not found' end,
        case when p."UnitPrice" is null then 'UnitPrice is null' end,
        case when cast(p."UnitPrice" as numeric) < 0 then 'UnitPrice is negative' end
    ) as quarantine_reason
from {{ source('raw', 'products') }} p
left join {{ ref('product_brand') }} b
    on b.brand = lower(p."Brand")
left join {{ ref('product_sub_category') }} s
    on s.sub_category = lower(p."SubcategoryName")
left join {{ ref('supplier') }} su
    on su.supplier_name = lower(trim(p."PrimarySupplier"))
where p."ProductCode" is null
    or p."ProductName" is null
    or b.brand_id is null
    or s.sub_category_id is null
    or p."UnitPrice" is null
    or cast(p."UnitPrice" as numeric) < 0
