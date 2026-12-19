select
    date_trunc('MONTH', order_date)::date as order_month,
    region,
    count(*) as order_count,
    sum(order_amount)::number(18, 2) as total_revenue

from {{ ref('fct_order') }}

group by
    date_trunc('MONTH', order_date)::date,
    region
