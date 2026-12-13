with orders_cte as (
    select
        o."OrderID" as "order_id",
        cu."customer_id",
        ci."city_id",
        ci_2."city_id" as "ship_to_city_id",
        ci_3."city_id" as "bill_to_city_id",
        o."OrderDate" as "order_date",
        o."OrderChannel" as "order_channel",
        o."Status" as "status",
        o."Priority" as "priority",
        o."GiftMessage" as "gift_message"
    from {{ source('raw', 'orders_2025') }} o
    left join {{ ref('customer') }} cu
        on cu."customer_name" = lower(o."CustomerName")
    left join {{ ref('city') }} ci
        on ci."city_name" = lower(o."CustomerCity")
    left join {{ ref('city') }} ci_2
        on ci_2."city_name" = lower(o."ShipToCity")
    left join {{ ref('city') }} ci_3
        on ci_3."city_name" = lower(o."BillToCity")

    union all

    select
        o."OrderID" as "order_id",
        cu."customer_id",
        ci."city_id",
        ci_2."city_id" as "ship_to_city_id",
        ci_3."city_id" as "bill_to_city_id",
        o."OrderDate" as "order_date",
        o."OrderChannel" as "order_channel",
        o."Status" as "status",
        o."Priority" as "priority",
        o."GiftMessage" as "gift_message"
    from {{ source('raw', 'orders_2026') }} o
    left join {{ ref('customer') }} cu
        on cu."customer_name" = lower(o."CustomerName")
    left join {{ ref('city') }} ci
        on ci."city_name" = lower(o."CustomerCity")
    left join {{ ref('city') }} ci_2
        on ci_2."city_name" = lower(o."ShipToCity")
    left join {{ ref('city') }} ci_3
        on ci_3."city_name" = lower(o."BillToCity")
)

select *
from orders_cte
where order_id is not null
    and order_date is not null
    and customer_id is not null
