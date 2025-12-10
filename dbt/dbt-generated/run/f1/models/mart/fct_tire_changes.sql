
  
  create view "admexam2"."main"."fct_tire_changes__dbt_tmp" as (
    WITH laps AS (
    SELECT * FROM "admexam2"."main"."Fundamental_2"
), compounds AS (
    SELECT * FROM "admexam2"."main"."dim_compounds"
), events AS (
    SELECT * FROM "admexam2"."main"."dim_events"
), weather AS (
    SELECT * FROM "admexam2"."main"."dim_weather"
), drivers AS (
    SELECT * FROM "admexam2"."main"."dim_drivers"
), race_stages AS (
    SELECT * FROM "admexam2"."main"."dim_race_stages"
), performance_bands AS (
    SELECT * FROM "admexam2"."main"."dim_performance_bands"
)

SELECT DISTINCT
    d.driver_code,
    e.event_name,
    e.event_date,
    pb.performance_band,
    w.air_temp_category,
    w.track_temp_category,
    l.tyre_change_lap,
    l.tyre_change_time,
    c.compound,
    l.laps_on_tyres,
    l.stint
FROM laps l
JOIN compounds c
    ON l.compound = c.compound
JOIN events e
    ON l.event_name = e.event_name
    AND l.event_date = e.event_date
JOIN weather w
    ON l.air_temp_category = w.air_temp_category
    AND l.track_temp_category = w.track_temp_category
    AND l.event_date = w.event_date
JOIN drivers d
    ON l.driver_code = d.driver_code
JOIN performance_bands pb
    ON l.performance_band = pb.performance_band
ORDER BY l.event_name, l.event_date DESC, l.tyre_change_lap
  );
