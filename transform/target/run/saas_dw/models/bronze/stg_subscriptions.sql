
  create view "saas_dw"."public_bronze"."stg_subscriptions__dbt_tmp"
    
    
  as (
    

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
  );