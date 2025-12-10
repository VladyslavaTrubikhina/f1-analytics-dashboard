
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        wind_speed_category as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_weather"
    group by wind_speed_category

)

select *
from all_values
where value_field not in (
    'Very Low (<5 km/h)','Low (5 to 15 km/h)','Moderate (15 to 25 km/h)','High (25 to 35 km/h)','Very High (>35 km/h)','Unknown'
)



  
  
      
    ) dbt_internal_test