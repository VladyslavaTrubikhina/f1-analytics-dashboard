
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select session_2_date_utc
from "admexam2"."main"."stg_schedule"
where session_2_date_utc is null



  
  
      
    ) dbt_internal_test