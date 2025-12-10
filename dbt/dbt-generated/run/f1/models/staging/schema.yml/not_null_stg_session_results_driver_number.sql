
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select driver_number
from "admexam2"."main"."stg_session_results"
where driver_number is null



  
  
      
    ) dbt_internal_test