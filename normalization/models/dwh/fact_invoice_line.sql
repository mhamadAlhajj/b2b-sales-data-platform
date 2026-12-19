select
    il.*,
    i.order_id,
    i.invoice_date,
    o.customer_id
from {{ ref('invoice_line') }} il
inner join {{ ref('invoice') }} i
    on il.invoice_id = i.invoice_id
left join {{ ref('order') }} o
    on o.order_id = i.order_id
