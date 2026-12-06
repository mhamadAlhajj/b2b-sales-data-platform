select 
    distinct 
    cast(cc."CustomerID" as integer) as customer_id , 
    c.contact_id ,
    cc."IsPrimary" as is_primary
from {{source('raw','customer_contacts')}} cc
inner join {{ref('contact')}} c 
on c.contact_name = lower(trim(cc."ContactName")) and c.email = lower(trim(cc."Email"))
where cc."CustomerID" is not null