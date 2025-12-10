
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        humidity_category as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_weather"
    group by humidity_category

)

select *
from all_values
where value_field not in (
    'Low (<30%)','Moderate (30% to 60%)','High (60% to 80%)','Very high (>80%)','Unknown'
)



  
  
      
    ) dbt_internal_test