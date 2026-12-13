select
    "Period" as period,
    "TargetRevenue" as target_revenue,
    concat_ws('; ',
        case when "Period" is null then 'Period is null' end,
        case when "TargetRevenue" is null then 'TargetRevenue is null' end,
        case when cast("TargetRevenue" as numeric) < 0 then 'TargetRevenue is negative' end
    ) as quarantine_reason
from {{ source('raw', 'sales_targets') }}
where "Period" is null
    or "TargetRevenue" is null
    or cast("TargetRevenue" as numeric) < 0
