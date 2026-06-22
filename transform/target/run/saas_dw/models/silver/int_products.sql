
  
    

  create  table "saas_dw"."public_silver"."int_products__dbt_tmp"
  
  
    as
  
  (
    

select
    id                                       as product_id,
    initcap(trim(name))                      as product_name,
    lower(trim(tier))                        as tier,
    monthly_price,
    annual_price,
    round(
        (1 - (annual_price / (monthly_price * 12))) * 100, 2
    )                                        as annual_discount_pct,
    max_users,
    is_active,
    created_at::date                         as created_date
from "saas_dw"."public_bronze"."stg_products"
where id is not null
  and monthly_price > 0
  );
  