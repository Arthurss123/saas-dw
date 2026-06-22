
    
    

select
    id as unique_field,
    count(*) as n_records

from "saas_dw"."public"."subscriptions"
where id is not null
group by id
having count(*) > 1


