
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select pressure
from "admexam2"."main"."stg_weather"
where pressure is null



  
  
      
    ) dbt_internal_test