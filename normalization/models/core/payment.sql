select 
    p."PaymentID" as payment_id,
    p."InvoiceID" as invoice_id,
    p."PayDate" as pay_date,
    p."Amount" as amount
from {{source('raw' , 'payments')}} p 
where "PaymentID" is not null