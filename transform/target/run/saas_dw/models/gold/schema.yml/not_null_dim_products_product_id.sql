
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select product_id
from "saas_dw"."public_gold"."dim_products"
where product_id is null



  
  
      
    ) dbt_internal_test