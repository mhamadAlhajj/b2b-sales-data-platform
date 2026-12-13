select
    currency,
    rate,
    cast(date as date) as date
from {{ ref('exchange_rate') }}
