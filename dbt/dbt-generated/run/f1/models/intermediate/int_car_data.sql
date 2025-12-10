
  
  create view "admexam2"."main"."int_car_data__dbt_tmp" as (
    SELECT
    *
FROM
    "admexam2"."main"."stg_car_data"
  );
