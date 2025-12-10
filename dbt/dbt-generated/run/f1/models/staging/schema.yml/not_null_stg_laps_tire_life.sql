
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select tire_life
from "admexam2"."main"."stg_laps"
where tire_life is null



  
  
      
    ) dbt_internal_test