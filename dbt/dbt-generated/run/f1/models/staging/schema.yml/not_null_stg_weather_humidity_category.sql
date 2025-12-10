
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select humidity_category
from "admexam2"."main"."stg_weather"
where humidity_category is null



  
  
      
    ) dbt_internal_test