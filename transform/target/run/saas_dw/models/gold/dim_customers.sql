
  
    

  create  table "saas_dw"."public_gold"."dim_customers__dbt_tmp"
  
  
    as
  
  (
    

select
    customer_id,
    customer_name,
    email,
    country_code,
    plan_tier,
    is_active,
    created_date,
    case plan_tier
        when 'free'       then '1 - Free'
        when 'starter'    then '2 - SMB'
        when 'pro'        then '3 - Mid-Market'
        when 'enterprise' then '4 - Enterprise'
        else 'Unknown'
    end                   as market_segment
from "saas_dw"."public_silver"."int_customers"
  );
  