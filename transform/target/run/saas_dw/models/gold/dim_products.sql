
  
    

  create  table "saas_dw"."public_gold"."dim_products__dbt_tmp"
  
  
    as
  
  (
    

select
    product_id,
    product_name,
    tier,
    monthly_price,
    annual_price,
    annual_discount_pct,
    max_users,
    is_active,
    created_date,
    case
        when monthly_price < 100  then 'Low Ticket'
        when monthly_price < 300  then 'Mid Ticket'
        else 'High Ticket'
    end                   as ticket_segment
from "saas_dw"."public_silver"."int_products"
  );
  