{{ config(materialized='table') }}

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
from {{ ref('stg_products') }}
where id is not null
  and monthly_price > 0