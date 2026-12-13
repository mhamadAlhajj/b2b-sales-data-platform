select
    cast("UserID" as integer) as customer_id,
    "Phone" as phone
from {{ source('raw', 'user_details') }}
where "UserID" is not null
