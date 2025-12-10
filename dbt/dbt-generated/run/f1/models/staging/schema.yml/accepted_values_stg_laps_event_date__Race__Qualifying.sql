
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        event_date as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_laps"
    group by event_date

)

select *
from all_values
where value_field not in (
    'Race','Qualifying'
)



  
  
      
    ) dbt_internal_test