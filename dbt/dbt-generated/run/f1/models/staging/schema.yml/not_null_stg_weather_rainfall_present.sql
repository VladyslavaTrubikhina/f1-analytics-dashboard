
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select rainfall_present
from "admexam2"."main"."stg_weather"
where rainfall_present is null



  
  
      
    ) dbt_internal_test