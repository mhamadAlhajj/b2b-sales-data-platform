with cte_days as (
    {{ dbt_utils.date_spine(
        datepart="day",
        start_date="cast('2025-01-01' as date)",
        end_date="cast('2027-01-01' as date)"
    ) }}
),

cte_dates as (
    select cast(date_day as date) as date_day
    from cte_days
)

select
    cast(to_char(date_day, 'YYYYMMDD') as int) as date_key,
    date_day,
    cast(extract(year from date_day) as int) as year,
    cast(extract(quarter from date_day) as int) as quarter,
    cast(extract(month from date_day) as int) as month_number,
    to_char(date_day, 'FMMonth') as month_name,
    to_char(date_day, 'YYYY-MM') as year_month,
    cast(extract(day from date_day) as int) as day_of_month,
    cast(extract(isodow from date_day) as int) as day_of_week,
    to_char(date_day, 'FMDay') as day_name,
    extract(isodow from date_day) in (6, 7) as is_weekend
from cte_dates
