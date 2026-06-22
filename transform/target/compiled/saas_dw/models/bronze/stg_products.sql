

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