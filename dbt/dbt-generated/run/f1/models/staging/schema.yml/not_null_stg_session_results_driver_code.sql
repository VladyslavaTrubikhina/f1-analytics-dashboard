
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select driver_code
from "admexam2"."main"."stg_session_results"
where driver_code is null



  
  
      
    ) dbt_internal_test