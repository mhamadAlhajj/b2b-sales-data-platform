with cte_lower_sub_category as (
    select distinct
        lower(coalesce("SubcategoryName", 'unknown')) as sub_category
    from {{ source('raw', 'products') }}
),

cte_id_sub_category as (
    select
        {{ dbt_utils.generate_surrogate_key(['sub_category']) }} as sub_category_id,
        sub_category
    from cte_lower_sub_category
),

cte_category as (
    select
        lower(trim(split_part("CategorySubcategory", '|', 1))) as category,
        lower(trim(split_part("CategorySubcategory", '|', 2))) as sub_category
    from {{ source('raw', 'subcategories') }}
)

select
    sc.sub_category_id,
    sc.sub_category as sub_category,
    c.category
from cte_id_sub_category sc
inner join cte_category c
    on c.sub_category = sc.sub_category
