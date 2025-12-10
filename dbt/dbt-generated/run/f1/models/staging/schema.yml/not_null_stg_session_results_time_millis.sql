
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select time_millis
from "admexam2"."main"."stg_session_results"
where time_millis is null



  
  
      
    ) dbt_internal_test