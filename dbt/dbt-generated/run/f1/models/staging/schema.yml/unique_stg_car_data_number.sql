
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    number as unique_field,
    count(*) as n_records

from "admexam2"."main"."stg_car_data"
where number is not null
group by number
having count(*) > 1



  
  
      
    ) dbt_internal_test