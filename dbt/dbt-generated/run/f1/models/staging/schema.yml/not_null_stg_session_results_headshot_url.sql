
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select headshot_url
from "admexam2"."main"."stg_session_results"
where headshot_url is null



  
  
      
    ) dbt_internal_test