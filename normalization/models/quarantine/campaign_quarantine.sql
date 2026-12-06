    select
        distinct
        trim("CampaignName") as campaign_name,
        trim("Channel")      as channel,
        cast("StartDate" as date)    as start_date,
        cast("EndDate" as date)      as end_date,
        "Budget"       as budget,
        concat_ws('; ',
            case when "CampaignName" is null then 'CampaignName is null' end,
            case when "StartDate" is null then 'StartDate is null' end
        ) as quarantine_reason
    from {{ source('raw','campaign_log') }}
    where "CampaignName" is  null or "StartDate" is null
