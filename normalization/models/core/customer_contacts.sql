with cte_lower_customer_contact as (
    select distinct
        cast(cc."CustomerID" as integer) as customer_id,
        lower(trim(cc."ContactName")) as contact_name,
        lower(trim(cc."Email")) as email,
        cc."IsPrimary" as is_primary
    from {{ source('raw', 'customer_contacts') }} cc
)

select
    customer_id,
    c.contact_id,
    is_primary
from cte_lower_customer_contact cc
inner join {{ ref('contact') }} c
    on c.contact_name = cc.contact_name
    and c.email = cc.email
where cc.customer_id is not null
