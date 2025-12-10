
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select grid_position
from "admexam2"."main"."stg_session_results"
where grid_position is null



  
  
      
    ) dbt_internal_test