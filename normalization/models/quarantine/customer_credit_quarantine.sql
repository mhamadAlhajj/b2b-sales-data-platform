select "UserID" as customer_id , "CreditLimit" as credit_limit
from {{source('raw' , 'user_details')}}
where "UserID" is null