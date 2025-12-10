
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select event_format
from "admexam2"."main"."stg_schedule"
where event_format is null



  
  
      
    ) dbt_internal_test