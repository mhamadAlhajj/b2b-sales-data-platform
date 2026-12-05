select
    "Period" as period,
    "TargetRevenue" as target_revenue
from {{source('raw','sales_targets')}}
where "Period" is null
   or "TargetRevenue" is null
   or "TargetRevenue" < 0
