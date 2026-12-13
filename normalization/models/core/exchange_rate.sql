select
    "Currency" as currency,
    "Rate" as rate,
    "Date" as date
from {{ source('raw', 'exchange_rates') }}
where "Currency" is not null
    and "Rate" is not null
    and cast("Rate" as numeric) > 0
    and "Date" is not null
