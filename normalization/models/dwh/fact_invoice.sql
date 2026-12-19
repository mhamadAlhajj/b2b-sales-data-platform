select i.* , o.customer_id
from {{ref('invoice')}} i 
left join {{ ref('order') }} o
    on o.order_id = i.order_id