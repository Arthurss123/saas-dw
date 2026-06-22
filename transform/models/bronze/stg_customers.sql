{{ config(materialized='view') }}

select
    id,
    name,
    email,
    country,
    plan_tier,
    is_active,
    created_at,
    updated_at
from {{ source('oltp', 'customers') }}