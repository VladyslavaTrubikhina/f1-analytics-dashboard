
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select event_name
from "admexam2"."main"."stg_race_control_messages"
where event_name is null



  
  
      
    ) dbt_internal_test