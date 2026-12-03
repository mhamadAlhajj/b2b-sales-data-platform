select cast("CustomerID" as integer) as customer_id , "ContactName" as customer_name, "Email" as email , "IsPrimary" as is_primary
from {{source('raw','customer_contacts')}}
where "CustomerID" is not null