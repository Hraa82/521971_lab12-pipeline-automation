-- Penjualan per region per bulan
select
    strftime(f.date_key, '%Y-%m') as ym,
    c.region,
    count(distinct f.order_id)    as orders,
    sum(f.quantity)               as units_sold,
    sum(f.total_amount)           as revenue
from {{ ref('fact_sales') }} f
join {{ ref('dim_customer') }} c on f.customer_id = c.customer_id
group by 1, 2
order by 1, 2