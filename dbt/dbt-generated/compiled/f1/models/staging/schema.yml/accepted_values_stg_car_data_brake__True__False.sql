
    
    

with all_values as (

    select
        brake as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_car_data"
    group by brake

)

select *
from all_values
where value_field not in (
    'True','False'
)


