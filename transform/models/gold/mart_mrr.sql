{{ config(materialized='table') }}

select
    date_trunc('month', started_date)::date     as month,
    tier,
    product_name,
    count(*)                                    as total_subscriptions,
    count(*) filter (where status = 'active')   as active_subscriptions,
    count(*) filter (where is_churned)          as churned_subscriptions,
    round(sum(mrr), 2)                          as total_mrr,
    round(sum(mrr) filter (where status = 'active'), 2) as active_mrr,
    round(avg(mrr), 2)                          as avg_mrr_per_sub
from {{ ref('fct_subscriptions') }}
group by 1, 2, 3
order by 1 desc, total_mrr desc