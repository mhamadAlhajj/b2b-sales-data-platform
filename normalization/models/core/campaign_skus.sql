with cte_campaign as (
    select
        campaign_id,
        trim(unnest(string_to_array("PromotedSKUs", ','))) as promoted_skus
    from {{ source('raw', 'campaign_skus') }} cs
    inner join {{ ref('campaign') }} c
        on c.campaign_name = lower(trim(cs."CampaignName"))
)

select *
from cte_campaign
where promoted_skus <> ''
    and promoted_skus <> ' '
