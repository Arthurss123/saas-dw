
  create view "saas_dw"."public_bronze"."stg_products__dbt_tmp"
    
    
  as (
    

select
    id,
    name,
    tier,
    monthly_price,
    annual_price,
    max_users,
    is_active,
    created_at
from "saas_dw"."public"."products"
  );