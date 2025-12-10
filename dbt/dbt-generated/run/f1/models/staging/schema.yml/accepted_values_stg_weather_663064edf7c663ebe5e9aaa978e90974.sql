
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        air_temp_category as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_weather"
    group by air_temp_category

)

select *
from all_values
where value_field not in (
    'Very low (<15°C)','Low (15°C to 20°C)','Moderate (20°C to 27°C)','High (27°C to 32°C)','Very High (>32°C)','Unknown'
)



  
  
      
    ) dbt_internal_test