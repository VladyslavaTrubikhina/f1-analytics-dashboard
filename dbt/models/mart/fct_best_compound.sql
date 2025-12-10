WITH laps AS (
    SELECT * FROM {{ ref("Fundamental_3") }}
), compounds AS (
    SELECT * FROM {{ ref("dim_compounds") }}
), weather AS (
    SELECT * FROM {{ ref("dim_weather") }}
)

SELECT DISTINCT
    c.compound,
    w.air_temp_category,
    w.track_temp_category,
    l.best_lap_time_seconds,
    l.avg_lap_time_seconds,
    l.best_lap_time_minutes,
    l.avg_lap_time_minutes
FROM laps l
JOIN compounds c
    ON l.compound = c.compound
JOIN weather w
    ON l.air_temp_category = w.air_temp_category
    AND l.track_temp_category = w.track_temp_category
ORDER BY 
    w.air_temp_category,
    w.track_temp_category,
    c.compound,
    l.best_lap_time_seconds