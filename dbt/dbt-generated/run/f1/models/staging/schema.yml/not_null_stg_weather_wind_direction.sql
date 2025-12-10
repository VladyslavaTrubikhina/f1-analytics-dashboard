
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select wind_direction
from "admexam2"."main"."stg_weather"
where wind_direction is null



  
  
      
    ) dbt_internal_test