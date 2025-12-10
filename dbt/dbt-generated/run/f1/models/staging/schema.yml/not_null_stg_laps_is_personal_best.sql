
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select is_personal_best
from "admexam2"."main"."stg_laps"
where is_personal_best is null



  
  
      
    ) dbt_internal_test