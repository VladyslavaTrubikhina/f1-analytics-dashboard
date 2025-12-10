
  
  create view "admexam2"."main"."dim_compounds__dbt_tmp" as (
    WITH star AS (
    SELECT 
        ROW_NUMBER() OVER () AS id,
        compound
    FROM (
        SELECT DISTINCT compound
        FROM "admexam2"."main"."stg_laps"
    ) sub
)

SELECT * FROM star
  );
