
  
  create view "admexam2"."main"."draft__dbt_tmp" as (
    WITH dutch_gp_laps AS (
    SELECT
        l.driver_code,
        l.driver_number,
        l.lap_number,
        l.event_name,
        l.lap_duration,
        l.sector_1_time,
        l.sector_2_time,
        l.sector_3_time,
        l.compound,
        l.tire_life,
        l.stint,
        l.speed_fl,
        l.lap_start_date,
        l.team_name,
        w.air_temp,
        w.track_temp,
        w.humidity,
        w.track_temp_category,
        w.air_temp_category
    FROM "admexam2"."main"."stg_laps" l
    JOIN "admexam2"."main"."stg_weather" w 
        ON l.event_date = w.event_date
    WHERE l.event_name = 'Dutch Grand Prix'
        AND l.lap_duration IS NOT NULL
        AND l.deleted = FALSE
),

team_avg_lap_times AS (
    SELECT
        team_name,
        AVG(EXTRACT(EPOCH FROM lap_duration)) AS team_avg_lap_time
    FROM dutch_gp_laps
    GROUP BY team_name
),

verstappen_performance AS (
    SELECT
        v.*,
        EXTRACT(EPOCH FROM v.lap_duration) AS lap_time_seconds,
        EXTRACT(EPOCH FROM v.sector_1_time) AS sector_1_seconds,
        EXTRACT(EPOCH FROM v.sector_2_time) AS sector_2_seconds,
        EXTRACT(EPOCH FROM v.sector_3_time) AS sector_3_seconds,
        t.team_avg_lap_time
    FROM dutch_gp_laps v
    JOIN team_avg_lap_times t ON v.team_name = t.team_name
    WHERE v.driver_code = 'VER'
),

other_cars_comparison AS (
    SELECT
        lap_number,
        team_name,
        driver_code,
        EXTRACT(EPOCH FROM lap_duration) AS lap_time_seconds,
        ROW_NUMBER() OVER (PARTITION BY lap_number ORDER BY EXTRACT(EPOCH FROM lap_duration)) AS position_percentile
    FROM dutch_gp_laps
),

car_strains AS (
    SELECT
        v.lap_number,
        v.lap_time_seconds,
        v.sector_1_seconds,
        v.sector_2_seconds,
        v.sector_3_seconds,
        v.compound,
        v.tire_life,
        v.stint,
        v.speed_fl,
        v.track_temp,
        v.air_temp,
        v.humidity,
        -- Sector strain indicators
        v.sector_1_seconds / NULLIF(v.sector_2_seconds, 0) AS sector_1_2_ratio,
        v.sector_2_seconds / NULLIF(v.sector_3_seconds, 0) AS sector_2_3_ratio,
        -- Performance comparison
        v.lap_time_seconds - v.team_avg_lap_time AS delta_to_team_avg,
        o.position_percentile,
        -- Throttle/Brake data (if available)
        c.throttle_number,
        c.brake,
        c.drs
    FROM verstappen_performance v
    LEFT JOIN other_cars_comparison o
        ON v.lap_number = o.lap_number AND o.driver_code = 'VER'
    LEFT JOIN "admexam2"."main"."stg_car_data" c
        ON v.driver_number = c.driver_number 
        AND v.event_name = c.event_name
        AND v.lap_start_date BETWEEN c.date AND c.date + INTERVAL '1 minute'
    WHERE c.event_name = 'Dutch Grand Prix'
        AND sector_1_seconds IS NOT NULL
        AND sector_2_seconds IS NOT NULL
        AND sector_3_seconds IS NOT NULL
)

-- SELECT
--     lap_number,
--     lap_time_seconds,
--     sector_1_seconds,
--     sector_2_seconds,
--     sector_3_seconds,
--     compound,
--     tire_life,
--     stint,
--     track_temp,
--     air_temp,
--     humidity,
--     sector_1_2_ratio,
--     sector_2_3_ratio,
--     delta_to_team_avg,
--     position_percentile,
--     throttle_number,
--     brake,
--     drs,
--     -- Strain indicators
--     CASE
--         WHEN sector_1_2_ratio > 1.1 THEN 'High strain in Sector 1'
--         WHEN sector_2_3_ratio > 1.1 THEN 'High strain in Sector 2'
--         ELSE 'Balanced strain'
--     END AS sector_strain,
--     CASE
--         WHEN throttle_number < 50 AND speed_fl < 200 THEN 'Heavy braking zone'
--         WHEN throttle_number > 90 AND speed_fl > 250 THEN 'High-speed strain'
--         ELSE 'Normal operation'
--     END AS mechanical_strain,
--     CASE
--         WHEN track_temp > 40 AND lap_time_seconds > delta_to_team_avg THEN 'Heat affecting performance'
--         WHEN track_temp < 25 AND lap_time_seconds > delta_to_team_avg THEN 'Cold affecting performance'
--         ELSE 'Normal thermal conditions'
--     END AS thermal_strain
-- FROM car_strains
-- ORDER BY lap_number

SELECT * FROM dutch_gp_laps
  );
