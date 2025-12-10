
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select throttle_number
from "admexam2"."main"."stg_car_data"
where throttle_number is null



  
  
      
    ) dbt_internal_test