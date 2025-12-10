
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        message_category as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_race_control_messages"
    group by message_category

)

select *
from all_values
where value_field not in (
    'Other','Drs','CarEvent','Flag','SafetyCar'
)



  
  
      
    ) dbt_internal_test