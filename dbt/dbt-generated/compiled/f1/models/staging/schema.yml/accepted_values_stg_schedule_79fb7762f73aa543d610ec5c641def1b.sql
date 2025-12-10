
    
    

with all_values as (

    select
        event_format as value_field,
        count(*) as n_records

    from "admexam2"."main"."stg_schedule"
    group by event_format

)

select *
from all_values
where value_field not in (
    'conventional','sprint','sprint_shootout'
)


