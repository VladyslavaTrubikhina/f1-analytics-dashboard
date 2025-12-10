
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    test_id as unique_field,
    count(*) as n_records

from "admexam2"."main"."test_predictions"
where test_id is not null
group by test_id
having count(*) > 1



  
  
      
    ) dbt_internal_test