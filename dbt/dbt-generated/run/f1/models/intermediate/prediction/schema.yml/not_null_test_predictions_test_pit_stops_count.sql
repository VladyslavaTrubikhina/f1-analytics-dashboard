
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select test_pit_stops_count
from "admexam2"."main"."test_predictions"
where test_pit_stops_count is null



  
  
      
    ) dbt_internal_test