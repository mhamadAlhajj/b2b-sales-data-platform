with invoice_cte as (
    select
        "InvoiceID" as invoice_id,
        "OrderID" as order_id,
        cast("InvoiceDate" as date) as invoice_date
    from {{ source('raw', 'invoices') }}
)

select
    *,
    'InvoiceID is null' as quarantine_reason
from invoice_cte
where invoice_id is null
