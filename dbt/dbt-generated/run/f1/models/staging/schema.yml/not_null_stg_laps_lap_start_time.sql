
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select lap_start_time
from "admexam2"."main"."stg_laps"
where lap_start_time is null



  
  
      
    ) dbt_internal_test