
    
    

with all_values as (

    select
        event_type as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_car_data"
    group by event_type

)

select *
from all_values
where value_field not in (
    'Race','Qualifying'
)


