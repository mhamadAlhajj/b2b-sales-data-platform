with cte_invoice_line as (
    select
        i."InvoiceLineID" as invoice_line_id,
        i."InvoiceID" as invoice_id ,
        p.product_id 
    from {{source('raw','invoice_lines')}} i
    inner join {{ref('product')}} p 
    on p.product_name = lower(trim(i."ProductName"))

)
select * 
from cte_invoice_line
where invoice_line_id is not null

