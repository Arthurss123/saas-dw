
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        plan_tier as value_field,
        count(*) as n_records

    from "saas_dw"."public_silver"."int_customers"
    group by plan_tier

)

select *
from all_values
where value_field not in (
    'free','starter','pro','enterprise'
)



  
  
      
    ) dbt_internal_test