
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select brake
from "admexam2"."main"."stg_car_data"
where brake is null



  
  
      
    ) dbt_internal_test