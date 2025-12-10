
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select total_laps
from "admexam2"."main"."stg_schedule"
where total_laps is null



  
  
      
    ) dbt_internal_test