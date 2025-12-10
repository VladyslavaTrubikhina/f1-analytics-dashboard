
    
    

with all_values as (

    select
        is_fresh_tire as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_laps"
    group by is_fresh_tire

)

select *
from all_values
where value_field not in (
    'True','False'
)


