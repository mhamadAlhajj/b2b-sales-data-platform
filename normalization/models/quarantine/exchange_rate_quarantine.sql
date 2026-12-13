select
    "Currency" as currency,
    "Rate" as rate,
    "Date" as date,
    concat_ws('; ',
        case when "Currency" is null then 'Currency is null' end,
        case when "Rate" is null then 'Rate is null' end,
        case when cast("Rate" as numeric) <= 0 then 'Rate is zero or negative' end,
        case when "Date" is null then 'Date is null' end
    ) as quarantine_reason
from {{ source('raw', 'exchange_rates') }}
where "Currency" is null
    or "Rate" is null
    or cast("Rate" as numeric) <= 0
    or "Date" is null
