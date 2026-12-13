select
    p.product_id,
    p.product_name,
    pb.brand,
    p.unit_price,
    p.supplier_id,
    psc.sub_category,
    psc.category,
    s.supplier_name
from {{ ref('product') }} p
inner join {{ ref('product_brand') }} pb
    on pb.brand_id = p.brand_id
inner join {{ ref('product_sub_category') }} psc
    on psc.sub_category_id = p.sub_category_id
left join {{ ref('supplier') }} s
    on s.supplier_id = p.supplier_id
