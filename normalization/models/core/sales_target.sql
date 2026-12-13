select
    "Period" as period,
    "TargetRevenue" as target_revenue
from {{ source('raw', 'sales_targets') }}
where "Period" is not null
    and "TargetRevenue" is not null
    and cast("TargetRevenue" as numeric) >= 0
