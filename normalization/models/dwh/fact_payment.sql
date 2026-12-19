select
    p.payment_id,
    p.invoice_id,
    o.customer_id,
    cast(p.pay_date as date) as pay_date,
    p.amount
from {{ ref('payment') }} p
left join {{ ref('invoice') }} i
    on i.invoice_id = p.invoice_id
left join {{ ref('order') }} o
    on o.order_id = i.order_id
