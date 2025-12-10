
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select compound
from "admexam2"."main"."stg_laps"
where compound is null



  
  
      
    ) dbt_internal_test