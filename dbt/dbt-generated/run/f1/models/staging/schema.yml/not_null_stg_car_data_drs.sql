
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select drs
from "admexam2"."main"."stg_car_data"
where drs is null



  
  
      
    ) dbt_internal_test