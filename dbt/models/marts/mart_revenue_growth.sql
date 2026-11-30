-- Pertumbuhan revenue bulan ke bulan (LAG)
with monthly as (
    select ym, sum(revenue) as revenue
    from {{ ref('mart_monthly_revenue') }}
    group by 1
)

select
    ym,
    revenue,
    lag(revenue) over (order by ym) as prev_revenue,
    round(
        (revenue - lag(revenue) over (order by ym)) * 100.0
        / nullif(lag(revenue) over (order by ym), 0),
    2) as growth_pct
from monthly
order by ym