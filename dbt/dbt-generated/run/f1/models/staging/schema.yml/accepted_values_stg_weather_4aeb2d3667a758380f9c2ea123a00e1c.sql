
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

with all_values as (

    select
        pressure_category as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_weather"
    group by pressure_category

)

select *
from all_values
where value_field not in (
    'Low (<990 hPa)','Moderate (990 to 1015 hPa)','High (1015 to 1025 hPa)','Very high (1020 to 1030 hPa)','Unknown'
)



  
  
      
    ) dbt_internal_test