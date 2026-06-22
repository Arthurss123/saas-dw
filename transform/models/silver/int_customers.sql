{{ config(materialized='table') }}

select
    id                       as customer_id,
    initcap(trim(name))      as customer_name,
    lower(trim(email))       as email,
    upper(trim(country))     as country_code,
    lower(trim(plan_tier))   as plan_tier,
    is_active,
    created_at::date         as created_date,
    updated_at
from {{ ref('stg_customers') }}
where email is not null
  and id is not null