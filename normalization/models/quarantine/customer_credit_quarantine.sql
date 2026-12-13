select
    "UserID" as customer_id,
    "CreditLimit" as credit_limit,
    concat_ws('; ',
        case when "UserID" is null then 'UserID is null' end
    ) as quarantine_reason
from {{ source('raw', 'user_details') }}
where "UserID" is null
