
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select wind_speed_category
from "admexam2"."main"."stg_weather"
where wind_speed_category is null



  
  
      
    ) dbt_internal_test