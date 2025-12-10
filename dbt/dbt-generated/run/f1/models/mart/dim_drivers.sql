
  
  create view "admexam2"."main"."dim_drivers__dbt_tmp" as (
    WITH star AS (
    SELECT 
        ROW_NUMBER() OVER (ORDER BY driver_code ASC) AS id,
        driver_code
    FROM (
        SELECT DISTINCT driver_code
        FROM "admexam2"."main"."stg_laps"
    ) sub
)

SELECT * FROM star
  );
