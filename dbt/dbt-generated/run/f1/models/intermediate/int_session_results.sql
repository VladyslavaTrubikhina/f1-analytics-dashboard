
  
  create view "admexam2"."main"."int_session_results__dbt_tmp" as (
    SELECT
    *
FROM
    "admexam2"."main"."stg_session_results"
  );
