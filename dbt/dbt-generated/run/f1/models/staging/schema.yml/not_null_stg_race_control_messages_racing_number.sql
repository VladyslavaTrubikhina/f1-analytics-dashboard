
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select racing_number
from "admexam2"."main"."stg_race_control_messages"
where racing_number is null



  
  
      
    ) dbt_internal_test