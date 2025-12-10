
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select team_name
from "admexam2"."main"."stg_session_results"
where team_name is null



  
  
      
    ) dbt_internal_test