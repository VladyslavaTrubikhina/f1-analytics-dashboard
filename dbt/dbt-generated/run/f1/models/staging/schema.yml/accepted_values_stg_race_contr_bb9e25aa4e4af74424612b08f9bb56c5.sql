
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        flag as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_race_control_messages"
    group by flag

)

select *
from all_values
where value_field not in (
    'Red','Yellow','Green','Blue','White','Black','Checkered'
)



  
  
      
    ) dbt_internal_test