
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select number_of_votes
from "admexam2"."main"."test_predictions"
where number_of_votes is null



  
  
      
    ) dbt_internal_test