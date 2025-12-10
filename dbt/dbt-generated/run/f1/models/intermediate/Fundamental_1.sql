
  
    
    

    create  table
      "admexam2"."main"."Fundamental_1__dbt_tmp"
  
    as (
      WITH laps_joined AS (
    SELECT
        l.driver_code,
        l.driver_number,
        l.lap_number,
        l.lap_duration,
        l.compound,
        l.tire_life,
        l.is_fresh_tire,
        l.lap_start_date,
        l.event_name,
        l.event_type,
        l.event_date,
        w.air_temp_category,
        w.track_temp_category,
        w.humidity_category,
        CASE
            WHEN l.lap_number <= s.total_laps * 0.33 THEN 'Beginning'
            WHEN l.lap_number <= s.total_laps * 0.66 THEN 'Middle'
            ELSE 'End'
        END AS race_stage
    FROM "admexam2"."main"."stg_laps" l
    JOIN "admexam2"."main"."stg_weather" w ON l.event_date = w.event_date
    JOIN "admexam2"."main"."stg_schedule" s ON l.event_date = s.event_date
    JOIN "admexam2"."main"."stg_session_results" sr 
        ON l.event_date = sr.event_date
        AND l.driver_code = sr.driver_code
    WHERE l.lap_duration IS NOT NULL
        AND l.compound IS NOT NULL
        AND l.tire_life IS NOT NULL
        AND sr.status ILIKE 'Finished'
), ranked_laps AS (
    SELECT
        *,
        -- Select and rank laps with similar weather conditions
        ROW_NUMBER() OVER (
            PARTITION BY event_date, event_name, air_temp_category, track_temp_category, race_stage
            ORDER BY lap_duration
        ) AS lap_time_rank,
        COUNT(*) OVER (
            PARTITION BY event_date, event_name, air_temp_category, track_temp_category, race_stage
        ) AS total_stage_laps
    FROM laps_joined
), lap_rank_labeled AS (
    SELECT *,
        CASE 
            WHEN lap_time_rank = 1 THEN 'Best'
            WHEN lap_time_rank = total_stage_laps THEN 'Worst'
            WHEN lap_time_rank = FLOOR(total_stage_laps / 2) THEN 'Median'
            ELSE NULL
        END AS performance_band
    FROM ranked_laps
), final_fundamental_1_output AS (
    SELECT DISTINCT
        event_name, -- dim_events
        event_date, -- dim_events
        driver_code,
        driver_number,
        lap_number,
        lap_duration,
        race_stage,
        performance_band,
        compound, -- dim_compounds
        tire_life,
        air_temp_category, -- dim_weather
        track_temp_category, -- dim_weather
        humidity_category -- dim_weather
    FROM lap_rank_labeled
    WHERE performance_band IS NOT NULL
)

SELECT * FROM final_fundamental_1_output
ORDER BY event_date, lap_number
    );
  
  