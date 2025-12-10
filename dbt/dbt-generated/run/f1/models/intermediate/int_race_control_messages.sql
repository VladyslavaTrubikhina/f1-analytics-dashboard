
  
  create view "admexam2"."main"."int_race_control_messages__dbt_tmp" as (
    SELECT
    *
FROM
    "admexam2"."main"."stg_race_control_messages"
  );
