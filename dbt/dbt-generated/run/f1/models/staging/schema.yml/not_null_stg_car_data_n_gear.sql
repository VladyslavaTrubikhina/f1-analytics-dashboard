
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select n_gear
from "admexam2"."main"."stg_car_data"
where n_gear is null



  
  
      
    ) dbt_internal_test