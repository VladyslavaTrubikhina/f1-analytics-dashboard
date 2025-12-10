
  
  create view "admexam2"."main"."dim_weather__dbt_tmp" as (
    WITH star AS (
    SELECT 
        ROW_NUMBER() OVER () AS id,
        event_date,
        air_temp_category,
        track_temp_category,
        humidity_category,
        pressure_category,
        wind_speed_category
    FROM (
        SELECT DISTINCT event_date, air_temp_category, track_temp_category, humidity_category, pressure_category, wind_speed_category
        FROM "admexam2"."main"."stg_weather"
    )
)
SELECT * FROM star
  );
