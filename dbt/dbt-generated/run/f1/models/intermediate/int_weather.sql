
  
  create view "admexam2"."main"."int_weather__dbt_tmp" as (
    WITH laps_weather_joined AS (
    SELECT
        l.driver_code,
        l.driver_number,
        l.lap_number,
        l.lap_duration,
        l.compound,
        l.tire_life,
        l.lap_start_date,
        l.event_name,
        l.event_type,
        l.track_status,
        w.air_temp_category,
        w.track_temp_category,
        w.humidity_category,
        w.wind_speed_category,
        -- Assign lap stage
        CASE
            WHEN l.lap_number <= total_laps.total_laps * 0.33 THEN 'Beginning'
            WHEN l.lap_number <= total_laps.total_laps * 0.66 THEN 'Middle'
            ELSE 'End'
        END AS race_stage
    FROM "admexam2"."main"."stg_laps" l
    LEFT JOIN "admexam2"."main"."stg_weather" w
        ON l.event_name = w.event_name
        AND ABS(DATE_PART('epoch', l.lap_start_date - w.time_interval)) < 60 -- align within 1 minute
    LEFT JOIN (
        SELECT event_name, MAX(total_laps) AS total_laps
        FROM "admexam2"."main"."stg_schedule"
        GROUP BY event_name
    ) total_laps
        ON l.event_name = total_laps.event_name
    WHERE l.lap_duration IS NOT NULL
), ranked_laps AS (
    SELECT
        *,
        ROW_NUMBER() OVER (PARTITION BY event_name, air_temp_category, track_temp_category, race_stage ORDER BY lap_duration) AS fastest_rank,
        COUNT(*) OVER (PARTITION BY event_name, air_temp_category, track_temp_category, race_stage) AS total_laps_stage
    FROM laps_weather_joined
), lap_ranked_labels AS (
    SELECT *,
        CASE 
            WHEN fastest_rank = 1 THEN 'Best'
            WHEN fastest_rank = total_laps_stage THEN 'Worst'
            WHEN fastest_rank = FLOOR(total_laps_stage / 2) THEN 'Median'
            ELSE NULL
        END AS performance_band
    FROM ranked_laps
), final_output AS (
    SELECT
        event_name,
        driver_code,
        driver_number,
        lap_number,
        lap_duration,
        race_stage,
        performance_band,
        compound,
        tire_life,
        air_temp_category,
        track_temp_category,
        humidity_category,
        wind_speed_category
    FROM lap_ranked_labels
    WHERE performance_band IS NOT NULL
)

SELECT * FROM final_output
  );
