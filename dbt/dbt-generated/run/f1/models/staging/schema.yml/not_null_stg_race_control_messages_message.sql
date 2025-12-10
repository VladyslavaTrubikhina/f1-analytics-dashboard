
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select message
from "admexam2"."main"."stg_race_control_messages"
where message is null



  
  
      
    ) dbt_internal_test