select 
    cast(cc."CustomerID" as integer) as customer_id , 
    c.contact_id ,
    cc."IsPrimary" as is_primary
from {{source('raw','customer_contacts')}} cc
inner join {{ref('contact')}} c 
on c.contact_name = lower(cc."ContactName") and c.email = lower(cc."Email")
where cc."CustomerID" is not null