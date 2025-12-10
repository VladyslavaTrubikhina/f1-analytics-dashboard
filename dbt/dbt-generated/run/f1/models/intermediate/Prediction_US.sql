
  
  create view "admexam2"."main"."Prediction_US__dbt_tmp" as (
    WITH top10_drivers_azerbaijan_gp_20240915 AS (
  SELECT driver_code, team_name, event_name, event_date, position
  FROM "admexam2"."main"."stg_session_results"
  WHERE "status" ILIKE 'Finished'
    AND event_type ILIKE 'Race'
  ORDER BY event_date DESC, position
  LIMIT 10
), top10_cars_joined AS (
    SELECT d.*
    FROM top10_drivers_azerbaijan_gp_20240915 d
    JOIN "admexam2"."main"."stg_car_data" c
        ON d.event_name = c.event_name
        AND d.event_date = c.event_date
        AND d.event_type = c.event_type
)

SELECT * from top10_drivers_azerbaijan_gp_20240915
  );
