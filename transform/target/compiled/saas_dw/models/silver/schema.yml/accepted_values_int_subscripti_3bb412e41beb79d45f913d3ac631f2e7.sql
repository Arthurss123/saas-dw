
    
    

with all_values as (

    select
        status as value_field,
        count(*) as n_records

    from "saas_dw"."public_silver"."int_subscriptions"
    group by status

)

select *
from all_values
where value_field not in (
    'active','churned','trial','paused'
)


