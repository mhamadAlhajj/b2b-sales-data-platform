select 
    p."PaymentID" as payment_id,
    p."InvoiceID" as invoice_id,
    p."PayDate" as pay_date,
    p."Amount" as amount,
    'PaymentID is null' as quarantine_reason
from {{source('raw' , 'payments')}} p 
where "PaymentID" is  null