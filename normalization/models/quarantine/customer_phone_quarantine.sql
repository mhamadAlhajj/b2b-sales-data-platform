select "UserID" as customer_id , "Phone" as phone 
from {{source('raw' , 'user_details')}}
where "UserID" is null