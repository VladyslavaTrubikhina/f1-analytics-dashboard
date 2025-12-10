
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select official_event_name
from "admexam2"."main"."stg_schedule"
where official_event_name is null



  
  
      
    ) dbt_internal_test