
  
    
    

    create  table
      "admexam2"."main"."Fundamental_3__dbt_tmp"
  
    as (
      WITH laps_with_weather AS (
    SELECT
        l.driver_code,
        l.lap_number,
        EXTRACT(EPOCH FROM l.lap_duration) AS lap_time_seconds,
        l.compound,
        l.tire_life,
        l.event_name,
        l.event_date,
        w.air_temp_category,
        w.track_temp_category
    FROM "admexam2"."main"."stg_laps" l
    JOIN "admexam2"."main"."stg_weather" w
        ON l.event_date = w.event_date
        AND l.event_name = w.event_name
    WHERE l.lap_duration IS NOT NULL
        AND l.compound IS NOT NULL
        AND l.tire_life IS NOT NULL
), compound_performance AS (
    SELECT
        compound,
        air_temp_category,
        track_temp_category,
        MIN(lap_time_seconds) AS best_lap_time_seconds,
        AVG(lap_time_seconds) AS avg_lap_time_seconds,
    FROM laps_with_weather
    GROUP BY compound, air_temp_category, track_temp_category
), formatted_results AS (
    SELECT DISTINCT
        compound,
        air_temp_category,
        track_temp_category,
        best_lap_time_seconds,
        avg_lap_time_seconds,
        CONCAT(
            FLOOR(best_lap_time_seconds / 60), ':', 
            LPAD(FLOOR(MOD(best_lap_time_seconds, 60))::TEXT, 2, '0'), '.', 
            LPAD(FLOOR((best_lap_time_seconds - FLOOR(best_lap_time_seconds)) * 1000)::TEXT, 3, '0')
        ) AS best_lap_time_minutes,
        CONCAT(
            FLOOR(avg_lap_time_seconds / 60), ':', 
            LPAD(FLOOR(MOD(avg_lap_time_seconds, 60))::TEXT, 2, '0'), '.', 
            LPAD(FLOOR((avg_lap_time_seconds - FLOOR(avg_lap_time_seconds)) * 1000)::TEXT, 3, '0')
        ) AS avg_lap_time_minutes
    FROM compound_performance
)

SELECT * FROM formatted_results
ORDER BY 
    air_temp_category,
    track_temp_category,
    compound,
    best_lap_time_seconds
    );
  
  