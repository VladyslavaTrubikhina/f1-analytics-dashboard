
    
    

select
    test_id as unique_field,
    count(*) as n_records

from "admexam2"."main"."test_predictions"
where test_id is not null
group by test_id
having count(*) > 1


