
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select lap_duration
from "admexam2"."main"."stg_laps"
where lap_duration is null



  
  
      
    ) dbt_internal_test