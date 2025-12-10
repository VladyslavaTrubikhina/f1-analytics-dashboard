
  
  create view "admexam2"."main"."fct_laps__dbt_tmp" as (
    WITH laps AS (
    SELECT * FROM "admexam2"."main"."Broader_US"
), compound AS (
    SELECT * FROM "admexam2"."main"."dim_compounds"
), events AS (
    SELECT * FROM "admexam2"."main"."dim_events"
), weather AS (
    SELECT * FROM "admexam2"."main"."dim_weather"
)

SELECT DISTINCT
    e.event_name,
    e.event_date,
    l.lap_number,
    l.lap_time_seconds,
    l.team_avg_lap_time_seconds,
    l.difference,
    l.other_cars_avg_lap_time_seconds,
    l.sector_1_seconds,
    l.sector_2_seconds,
    l.sector_3_seconds,
    l.compound,
    w.air_temp_category,
    w.track_temp_category,
    l.speed_fl
FROM laps l
JOIN compound c
    ON l.compound = c.compound
JOIN events e
    ON l.event_name = e.event_name
    AND l.event_date = e.event_date
JOIN weather w
    ON l.air_temp_category = w.air_temp_category
    AND l.track_temp_category = w.track_temp_category
ORDER BY l.event_name, l.event_date DESC, l.lap_number
  );
