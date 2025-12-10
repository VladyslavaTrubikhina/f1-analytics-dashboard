
  
    
    

    create  table
      "admexam2"."main"."Prediction_US__dbt_tmp"
  
    as (
      WITH top10_drivers_dutch_gp_20240825 AS (
  SELECT position, driver_code, driver_number, team_name, event_name, event_date, event_type
  FROM "admexam2"."main"."stg_session_results"
  WHERE event_name ILIKE 'Dutch Grand Prix' 
    AND event_type ILIKE 'Race'
    AND position >= 1 AND position <=10
  ORDER BY event_date DESC, position
  LIMIT 10
), laps_joined AS (
    SELECT 
      d.position,
      d.driver_code,
      d.team_name,
      d.event_date,
      d.event_name,
      d.event_type,
      l.lap_duration,
      COUNT(l.pit_in_time) FILTER (WHERE l.pit_in_time IS NOT NULL)
        OVER (PARTITION BY d.event_date, d.driver_code) AS pit_stops_count,
      l.compound,
      l.speed_fl,
      l.speed_st
    FROM top10_drivers_dutch_gp_20240825 d
    JOIN "admexam2"."main"."stg_laps" l
        ON d.event_name = l.event_name
        AND d.event_date = l.event_date
        AND d.event_type = l.event_type
        AND d.driver_number = l.driver_number
    WHERE pit_in_time IS NOT NULL
      OR pit_out_time IS NOT NULL
    ORDER BY d.event_date DESC, d.position ASC
), weather_joined AS (
    SELECT
      l.*,
      w.air_temp,
      w.track_temp,
      w.humidity
    FROM laps_joined l
    JOIN "admexam2"."main"."stg_weather" w
      ON l.event_name = w.event_name
        AND l.event_date = w.event_date
        AND l.event_type = w.event_type
), rate_categories AS (
    SELECT 
        position,
        driver_code,
        team_name,
        event_date,
        lap_duration,
        pit_stops_count,
        compound,
        CASE compound
            WHEN 'HARD' THEN 10
            WHEN 'MEDIUM' THEN 20
            WHEN 'ULTRASOFT' THEN 30
            WHEN 'WET' THEN 40
            WHEN 'SUPERSOFT' THEN 50
            WHEN 'SOFT' THEN 60
            WHEN 'INTERMEDIATE' THEN 70
            ELSE NULL
        END AS compound_num,
        air_temp,
        track_temp,
        humidity
    FROM weather_joined
    WHERE compound_num IS NOT NULL
      AND air_temp IS NOT NULL
      AND track_temp IS NOT NULL
      AND humidity IS NOT NULL
)

SELECT *
FROM rate_categories
ORDER BY event_date DESC, position ASC
    );
  
  