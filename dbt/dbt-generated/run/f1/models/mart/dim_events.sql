
  
  create view "admexam2"."main"."dim_events__dbt_tmp" as (
    WITH star AS (
    SELECT 
        ROW_NUMBER() OVER (ORDER BY event_name, event_date DESC) AS id,
        event_name,
        event_date
    FROM (
        SELECT DISTINCT event_name, event_date
        FROM "admexam2"."main"."stg_schedule"
    )
)
SELECT * FROM star
  );
