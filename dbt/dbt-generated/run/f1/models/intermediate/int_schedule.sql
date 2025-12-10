
  
  create view "admexam2"."main"."int_schedule__dbt_tmp" as (
    SELECT
    *
FROM
    "admexam2"."main"."stg_schedule"
  );
