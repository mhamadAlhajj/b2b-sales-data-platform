select
    "Currency" as currency,
    "Rate" as rate,
    "Date" as date
from {{source('raw','exchange_rates')}}
where "Currency" is null
   or "Rate" is null
   or cast("Rate" as numeric) <= 0
   or "Date" is null
