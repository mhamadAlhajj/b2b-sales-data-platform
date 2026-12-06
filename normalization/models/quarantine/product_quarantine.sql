select
    p."ProductCode" as product_id,
    lower(trim(p."ProductName")) as product_name,
    b.brand_id,
    s.sub_category_id,
    p."UnitPrice" as unit_price,
    su.supplier_id
from {{source('raw' , 'products')}} p
left join {{ref('product_brand')}} b
on b.brand = lower(p."Brand")
left join {{ref('product_sub_category')}} s
on s.sub_category = lower(p."SubcategoryName")
left join {{ref('supplier')}} su
on su.supplier_name = lower(trim(p."PrimarySupplier"))
where p."ProductCode" is null
   or p."ProductName" is null
   or b.brand_id is null
   or s.sub_category_id is null
   or p."UnitPrice" is null
   or cast(p."UnitPrice" as numeric) < 0
