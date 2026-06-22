{{ config(materialized='table') }}

select
    id                                    as subscription_id,
    customer_id,
    product_id,
    lower(trim(billing_cycle))            as billing_cycle,
    lower(trim(status))                   as status,
    started_at::date                      as started_date,
    ended_at::date                        as ended_date,
    mrr,
    case
        when ended_at is not null
        then (ended_at::date - started_at::date)
    end                                   as duration_days,
    (status = 'churned')                  as is_churned,
    created_at,
    updated_at
from {{ ref('stg_subscriptions') }}
where customer_id is not null
  and product_id is not null