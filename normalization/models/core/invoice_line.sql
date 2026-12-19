with cte_invoice_line as (
    select
        i."InvoiceLineID" as invoice_line_id,
        i."InvoiceID" as invoice_id,
        p.product_id,
        lower(trim(i."ProductName")) as product_name,
        cast(i."Amount" as numeric) as amount
    from {{ source('raw', 'invoice_lines') }} i
    left join {{ ref('product') }} p
        on p.product_name = lower(trim(i."ProductName"))
)

select *
from cte_invoice_line
where invoice_line_id is not null
    and product_id is not null
