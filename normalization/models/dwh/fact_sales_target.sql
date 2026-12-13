select
    period,
    to_date(period, 'YYYY-MM') as month,
    target_revenue
from {{ ref('sales_target') }}
