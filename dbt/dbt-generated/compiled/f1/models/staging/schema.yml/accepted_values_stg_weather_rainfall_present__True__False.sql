
    
    

with all_values as (

    select
        rainfall_present as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_weather"
    group by rainfall_present

)

select *
from all_values
where value_field not in (
    'True','False'
)


