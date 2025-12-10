
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select wind_speed
from "admexam2"."main"."stg_weather"
where wind_speed is null



  
  
      
    ) dbt_internal_test