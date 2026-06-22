

select
    id,
    customer_id,
    product_id,
    billing_cycle,
    status,
    started_at,
    ended_at,
    mrr,
    created_at,
    updated_at
from "saas_dw"."public"."subscriptions"