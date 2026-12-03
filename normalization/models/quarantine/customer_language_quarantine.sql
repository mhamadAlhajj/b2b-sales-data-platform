select  "CustomerID" as customer_id , "SupportLanguage" as support_language
from {{source('raw' , 'customer_preferences')}}
where "CustomerID" is null