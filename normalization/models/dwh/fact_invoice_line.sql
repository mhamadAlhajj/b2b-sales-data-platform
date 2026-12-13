select
    il.*,
    i.order_id,
    i.invoice_date
from {{ ref('invoice_line') }} il
inner join {{ ref('invoice') }} i
    on il.invoice_id = i.invoice_id
