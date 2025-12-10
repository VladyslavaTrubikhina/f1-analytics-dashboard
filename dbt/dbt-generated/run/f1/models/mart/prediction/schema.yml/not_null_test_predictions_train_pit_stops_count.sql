
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select train_pit_stops_count
from "admexam2"."main"."test_predictions"
where train_pit_stops_count is null



  
  
      
    ) dbt_internal_test