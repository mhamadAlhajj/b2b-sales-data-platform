with cte_sub_category as (
    select distinct
        {{ dbt_utils.generate_surrogate_key(['"SubcategoryName"']) }} as sub_category_id,
        lower(coalesce("SubcategoryName" , 'unknown')) as sub_category
    from {{source('raw' , 'products')}}
),
cte_category as (
    select 
        lower(trim(split_part("CategorySubcategory" , '|' , 1))) as category,
        lower(trim(split_part("CategorySubcategory" , '|' , 2))) as sub_category
    from {{source('raw','subcategories')}} 
)
select sc.sub_category_id , sc.sub_category as sub_category , c.category 
from cte_sub_category sc
full join cte_category c 
on c.sub_category = sc.sub_category
