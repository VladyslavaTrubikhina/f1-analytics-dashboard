
  
    
    

    create  table
      "admexam2"."main"."Fundamental_2__dbt_tmp"
  
    as (
      WITH laps_weather_joined AS (
    SELECT
        l.driver_code,
        l.lap_number,
        l.lap_duration,
        l.compound,
        l.tire_life,
        l.stint,
        l.lap_start_date,
        l.event_name,
        l.event_date,
        w.air_temp_category,
        w.track_temp_category,
        w.humidity_category
    FROM "admexam2"."main"."stg_laps" l
    JOIN "admexam2"."main"."stg_weather" w 
        ON l.event_date = w.event_date
    WHERE l.lap_duration IS NOT NULL
        AND l.tire_life IS NOT NULL
        AND l.stint IS NOT NULL
), driver_performance_by_weather AS (
    SELECT
        driver_code,
        event_name,
        event_date,
        air_temp_category,
        track_temp_category,
        SUM(EXTRACT(EPOCH FROM lap_duration)) AS total_time_seconds,
        COUNT(*) AS laps_count
    FROM laps_weather_joined
    GROUP BY driver_code, event_name, event_date, air_temp_category, track_temp_category
), ranked_drivers_by_weather AS (
    SELECT
        *,
        ROW_NUMBER() OVER (
            PARTITION BY event_name, air_temp_category, track_temp_category
            ORDER BY total_time_seconds ASC
        ) AS performance_rank,
        COUNT(*) OVER (
            PARTITION BY event_name, air_temp_category, track_temp_category
        ) AS drivers_in_group
    FROM driver_performance_by_weather
), selected_performers AS (
    SELECT
        *,
        CASE
            WHEN performance_rank = 1 THEN 'Best'
            WHEN performance_rank = drivers_in_group THEN 'Worst'
            WHEN performance_rank = FLOOR(drivers_in_group / 2) THEN 'Median'
            ELSE NULL
        END AS performance_band
    FROM ranked_drivers_by_weather
    WHERE performance_rank = 1
        OR performance_rank = drivers_in_group
        OR performance_rank = FLOOR(drivers_in_group / 2)
), driver_laps_with_weather AS (
    SELECT 
        l.*,
        s.performance_band
    FROM laps_weather_joined l
    JOIN selected_performers s
        ON l.driver_code = s.driver_code
        AND l.event_name = s.event_name
        AND l.event_date = s.event_date
        AND l.air_temp_category = s.air_temp_category
        AND l.track_temp_category = s.track_temp_category
), tyre_changes AS (
    SELECT
        *,
        LEAD(tire_life) OVER (PARTITION BY driver_code, event_name, performance_band ORDER BY lap_number) AS next_tire_life,
        LEAD(stint) OVER (PARTITION BY driver_code, event_name, performance_band ORDER BY lap_number) AS next_stint
    FROM driver_laps_with_weather
), tyre_change_points AS (
    SELECT DISTINCT
        driver_code, -- dim_drivers
        event_name, -- dim_events
        event_date, -- dim_events
        performance_band, -- dim_performance_bands
        air_temp_category, -- dim_weather
        track_temp_category, -- dim_weather
        lap_number AS tyre_change_lap,
        lap_start_date AS tyre_change_time,
        compound, -- dim_compounds
        tire_life AS laps_on_tyres,
        stint
    FROM tyre_changes
    WHERE
        (next_tire_life IS NOT NULL AND next_tire_life < tire_life)
        OR (next_stint IS NOT NULL AND next_stint <> stint)
)

SELECT * FROM tyre_change_points
ORDER BY event_date, event_name, performance_band, tyre_change_lap
    );
  
  