
  
  create view "admexam2"."main"."fct_tire_performance__dbt_tmp" as (
    WITH laps AS (
    SELECT * FROM "admexam2"."main"."Fundamental_1"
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
    e.event_name,
    e.event_date,
    d.driver_code,
    l.driver_number,
    l.lap_number,
    l.lap_duration,
    rs.race_stage,
    pb.performance_band,
    c.compound,
    l.tire_life,
    w.air_temp_category,
    w.track_temp_category,
    w.humidity_category
FROM laps l
JOIN compounds c
    ON l.compound = c.compound
JOIN events e
    ON l.event_name = e.event_name
    AND l.event_date = e.event_date
JOIN weather w
    ON l.air_temp_category = w.air_temp_category
    AND l.track_temp_category = w.track_temp_category
    AND l.humidity_category = w.humidity_category
JOIN drivers d
    ON l.driver_code = d.driver_code
JOIN race_stages rs
    ON l.race_stage = rs.race_stage
JOIN performance_bands pb
    ON l.performance_band = pb.performance_band
WHERE pb.performance_band IS NOT NULL
ORDER BY l.event_name, l.event_date DESC, l.lap_number
  );
