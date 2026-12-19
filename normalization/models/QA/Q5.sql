-- How long do customers take to pay ?

with distinct_order as (
    select distinct order_id , customer_id , order_date 
    from {{ref('fact_sales')}}
),
first_payment as (
    select * 
    from (
        select payment_id , invoice_id , pay_date , amount , row_number() over (partition by invoice_id order by pay_date asc) as rn 
        from {{ref('fact_payment')}}
        )
    where rn = 1
)
select il.customer_id , count(*) as paid_invoices , round(avg(pay_date::date - invoice_date::date),2) as avg_days_to_pay
from first_payment p 
inner join {{ref('fact_invoice')}} il 
on il.invoice_id = p.invoice_id
group by il.customer_id
