{{ config(materialized='table') }}

select
    s.subscription_id,
    s.customer_id,
    s.product_id,
    s.billing_cycle,
    s.status,
    s.started_date,
    s.ended_date,
    s.duration_days,
    s.is_churned,
    s.mrr,
    s.mrr * 12                  as arr,
    c.customer_name,
    c.country_code,
    c.market_segment,
    p.product_name,
    p.tier,
    p.ticket_segment
from {{ ref('int_subscriptions') }}   s
left join {{ ref('dim_customers') }}  c on s.customer_id = c.customer_id
left join {{ ref('dim_products') }}   p on s.product_id  = p.product_id