
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select air_temp_category
from "admexam2"."main"."stg_weather"
where air_temp_category is null



  
  
      
    ) dbt_internal_test