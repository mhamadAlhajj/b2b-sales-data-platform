select "CustomerID" as customer_id , "ContactName" as contact_name, "Email" as email , "IsPrimary" as is_primary
from {{source('raw','customer_contacts')}}
where "CustomerID" is null