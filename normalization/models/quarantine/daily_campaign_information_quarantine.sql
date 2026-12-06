with cte_distinct_campaign as (
    select
        c.campaign_id ,
        trim(cl."CampaignName") as campaign_name,
        cast(cl."StartDate" as date)    as start_date,
        cast(cl."Date" as date) as daily_date,
        cast(cl."Impressions" as int) as impressions ,
        cast(cl."Clicks" as int) as clicks,
        cast(cl."Spend" as float) as spend 
    from {{ source('raw','campaign_log') }} cl
    inner join {{ref('campaign')}} c
    on c.campaign_name = lower(trim(cl."CampaignName")) and c.start_date = cast(cl."StartDate" as date)
    where "CampaignName" is not null and "StartDate" is not null
)
select
    campaign_id,
    daily_date,
    impressions, 
    clicks,
    spend,
    concat_ws('; ',
        case when campaign_id is null then 'campaign not found' end,
        case when start_date is null then 'StartDate is null' end,
        case when clicks is null then 'Clicks is null' end,
        case when impressions is null then 'Impressions is null' end,
        case when spend is null then 'Spend is null' end,
        case when clicks < 0 then 'Clicks is negative' end,
        case when impressions < 0 then 'Impressions is negative' end,
        case when spend < 0 then 'Spend is negative' end
    ) as quarantine_reason
from cte_distinct_campaign
where campaign_id is null or start_date is null or clicks is null or impressions is null or spend is null
   or clicks < 0 or impressions < 0 or spend < 0