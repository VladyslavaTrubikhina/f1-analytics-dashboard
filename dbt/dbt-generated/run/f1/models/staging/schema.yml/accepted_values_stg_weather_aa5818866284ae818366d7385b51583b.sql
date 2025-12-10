
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        track_temp_category as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_weather"
    group by track_temp_category

)

select *
from all_values
where value_field not in (
    'Very Low (<20°C)','Low (20°C to 30°C)','Moderate (30°C to 40°C)','High (40°C to 50°C)','Very High (>50°C)','Unknown'
)



  
  
      
    ) dbt_internal_test