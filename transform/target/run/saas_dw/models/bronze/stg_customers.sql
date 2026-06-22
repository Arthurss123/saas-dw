
  create view "saas_dw"."public_bronze"."stg_customers__dbt_tmp"
    
    
  as (
    

select
    id,
    name,
    email,
    country,
    plan_tier,
    is_active,
    created_at,
    updated_at
from "saas_dw"."public"."customers"
  );