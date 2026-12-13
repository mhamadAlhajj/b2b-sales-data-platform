select
    cast("CustomerID" as int) as customer_id,
    lower(trim("CustomerName")) as customer_name,
    trim("Segment") as segment,
    "AddressID" as address_id,
    trim("AccountManager") as account_manager,
    trim("PaymentTerms") as payment_terms,
    concat_ws('; ',
        case when "CustomerID" is null then 'CustomerID is null' end,
        case when "CustomerName" is null then 'CustomerName is null' end
    ) as quarantine_reason
from {{ source('raw', 'cust_master') }}
where "CustomerID" is null
    or "CustomerName" is null
