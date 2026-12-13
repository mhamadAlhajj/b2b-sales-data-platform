select
    payment_id,
    invoice_id,
    cast(pay_date as date) as pay_date,
    amount
from {{ ref('payment') }}
