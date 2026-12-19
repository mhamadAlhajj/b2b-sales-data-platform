-- which invoices are still open?
select invoice_id, invoice_date, customer_id
from {{ref('fact_invoice')}} i
where not exists (
    select 1 from {{ ref('fact_payment') }} p
    where p.invoice_id = i.invoice_id
)
order by i.invoice_date