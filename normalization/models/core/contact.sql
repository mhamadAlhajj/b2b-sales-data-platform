with cte_lower_contacts as (
    select 
        distinct 
        lower("ContactName") as contact_name, 
        lower("Email") as email 
from {{source('raw','customer_contacts')}}
)
select 
    {{ dbt_utils.generate_surrogate_key(['contact_name', 'email']) }} as contact_id,
    contact_name, 
    email 
from cte_lower_contacts
