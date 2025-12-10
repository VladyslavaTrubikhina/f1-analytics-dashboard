
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select time_interval
from "admexam2"."main"."stg_weather"
where time_interval is null



  
  
      
    ) dbt_internal_test