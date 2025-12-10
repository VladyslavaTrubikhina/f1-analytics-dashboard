
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select number
from "admexam2"."main"."stg_car_data"
where number is null



  
  
      
    ) dbt_internal_test