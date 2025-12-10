
  
  create view "admexam2"."main"."dim_race_stages__dbt_tmp" as (
    WITH star AS (
    SELECT 
        ROW_NUMBER() OVER () AS id,
        race_stage
    FROM (
        SELECT DISTINCT race_stage
        FROM "admexam2"."main"."Fundamental_1"
    ) sub
)

SELECT * FROM star
  );
