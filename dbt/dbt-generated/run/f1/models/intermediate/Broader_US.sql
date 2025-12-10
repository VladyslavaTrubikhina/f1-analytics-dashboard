
  
    
    

    create  table
      "admexam2"."main"."Broader_US__dbt_tmp"
  
    as (
      WITH dutch_gp_laps AS (
    SELECT
        l.driver_code,
        l.driver_number,
        l.lap_number,
        l.event_name,
        l.event_date,
        l.lap_duration,
        EXTRACT(EPOCH FROM l.sector_1_session_time) AS sector_1_seconds,
        EXTRACT(EPOCH FROM l.sector_2_session_time) AS sector_2_seconds,
        EXTRACT(EPOCH FROM l.sector_3_session_time) AS sector_3_seconds,
        l.compound,
        l.speed_fl,
        l.lap_start_date,
        l.team_name,
        w.track_temp_category,
        w.air_temp_category
    FROM "admexam2"."main"."stg_laps" l
    INNER JOIN "admexam2"."main"."stg_weather" w 
        ON l.event_date = w.event_date
    WHERE l.lap_duration IS NOT NULL
        AND l.speed_fl IS NOT NULL
),
team_avg_lap_times AS (
    SELECT
        team_name,
        lap_number,
        AVG(EXTRACT(EPOCH FROM lap_duration)) AS team_avg_lap_time_seconds
    FROM dutch_gp_laps
    GROUP BY lap_number, team_name
),
verstappen_performance AS (
    SELECT
        dgp.*,
        t.team_avg_lap_time_seconds
    FROM dutch_gp_laps dgp
    JOIN team_avg_lap_times t 
        ON dgp.team_name = t.team_name
        AND dgp.lap_number = t.lap_number
    WHERE dgp.driver_code = 'VER'
),
other_cars_avg AS (
    SELECT
        lap_number,
        AVG(EXTRACT(EPOCH FROM lap_duration)) AS other_cars_avg_lap_time_seconds
    FROM dutch_gp_laps
    WHERE driver_code != 'VER'
    GROUP BY lap_number
),
car_strains AS (
    SELECT
        v.event_name,
        v.event_date,
        v.lap_number,
        EXTRACT(EPOCH FROM v.lap_duration) AS lap_time_seconds,
        v.team_avg_lap_time_seconds,
        o.other_cars_avg_lap_time_seconds,
        v.sector_1_seconds,
        v.sector_2_seconds,
        v.sector_3_seconds,
        v.compound,
        v.track_temp_category,
        v.air_temp_category,
        v.speed_fl
    FROM verstappen_performance v
    JOIN other_cars_avg o
        ON v.lap_number = o.lap_number
    WHERE v.sector_1_seconds IS NOT NULL
        AND v.sector_2_seconds IS NOT NULL
        AND v.sector_3_seconds IS NOT NULL
)

SELECT DISTINCT
    event_name, -- dim_events
    event_date, -- dim_events
    lap_number, -- fct_laps
    lap_time_seconds, -- fct_laps
    team_avg_lap_time_seconds, -- fct_laps
    CASE
        WHEN team_avg_lap_time_seconds < other_cars_avg_lap_time_seconds THEN ROUND(other_cars_avg_lap_time_seconds - team_avg_lap_time_seconds, 2)
        WHEN team_avg_lap_time_seconds > other_cars_avg_lap_time_seconds THEN ROUND(team_avg_lap_time_seconds - other_cars_avg_lap_time_seconds, 2)
        ELSE 0
    END AS difference,
    other_cars_avg_lap_time_seconds, -- fct_laps
    sector_1_seconds, -- fct_laps
    sector_2_seconds, -- fct_laps
    sector_3_seconds, -- fct_laps
    compound, -- dim_combounds
    track_temp_category, -- dim_weather
    air_temp_category, -- dim_weather
    speed_fl -- fct_laps
FROM car_strains
ORDER BY event_name, event_date DESC, lap_number
    );
  
  