select
    cu.customer_id,
    cu.customer_name,
    cu.segment,
    cu.account_manager,
    cu.payment_terms,
    c.contact_name,
    c.email,
    ccr.credit_limit,
    cp.phone,
    a.street,
    ci.city_id,
    ci.city_name,
    r.region_name
from {{ ref('customer') }} cu
left join {{ ref('customer_contacts') }} cc
    on cc.customer_id = cu.customer_id
    and cc.is_primary = 'True'
left join {{ ref('contact') }} c
    on c.contact_id = cc.contact_id
left join {{ ref('customer_credit') }} ccr
    on ccr.customer_id = cu.customer_id
left join {{ ref('customer_phone') }} cp
    on cp.customer_id = cu.customer_id
left join {{ ref('address') }} a
    on a.address_id = cu.address_id
left join {{ ref('city') }} ci
    on a.city_id = ci.city_id
left join {{ ref('region') }} r
    on r.region_id = ci.region_id
