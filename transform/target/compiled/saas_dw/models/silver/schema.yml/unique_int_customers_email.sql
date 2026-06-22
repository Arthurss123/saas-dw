
    
    

select
    email as unique_field,
    count(*) as n_records

from "saas_dw"."public_silver"."int_customers"
where email is not null
group by email
having count(*) > 1


