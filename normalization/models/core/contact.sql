select 
    {{ dbt_utils.generate_surrogate_key(['"ContactName"', '"Email"']) }} as contact_id,
    lower("ContactName") as contact_name, 
    lower("Email") as email 
from {{source('raw','customer_contacts')}}
