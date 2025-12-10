
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        event_type as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_race_control_messages"
    group by event_type

)

select *
from all_values
where value_field not in (
    'Race','Qualifying'
)



  
  
      
    ) dbt_internal_test