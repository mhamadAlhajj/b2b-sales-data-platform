select
    cast("UserID" as integer) as customer_id,
    "CreditLimit" as credit_limit
from {{ source('raw', 'user_details') }}
where "UserID" is not null
