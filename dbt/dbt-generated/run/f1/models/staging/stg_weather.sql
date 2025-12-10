
  
    
    

    create  table
      "admexam2"."main"."stg_weather__dbt_tmp"
  
    as (
      WITH clean_weather AS (
    SELECT
        Time::INTERVAL AS time_interval,
        AirTemp::FLOAT AS air_temp,
        Humidity::FLOAT AS humidity,
        Pressure::FLOAT AS pressure,
        Rainfall::BOOLEAN AS rainfall_present,
        TrackTemp::FLOAT AS track_temp,
        WindDirection::INT AS wind_direction,
        WindSpeed::FLOAT AS wind_speed,
        CAST(
            SUBSTRING("date", 1, 4) || '-' || 
            SUBSTRING("date", 5, 2) || '-' || 
            SUBSTRING("date", 7, 2) 
            AS DATE
        ) AS event_date,
        "event"::TEXT AS event_name,
        "type"::TEXT AS event_type
    FROM "admexam2"."main"."weather"
), 
categorized_weather AS (
    SELECT 
        time_interval,
        air_temp,
        CASE 
            WHEN air_temp < 15 THEN 'Very low (<15°C)'
            WHEN air_temp >= 15 AND air_temp < 20 THEN 'Low (15°C to 20°C)'
            WHEN air_temp >= 20 AND air_temp < 27 THEN 'Moderate (20°C to 27°C)'
            WHEN air_temp >= 27 AND air_temp <= 32 THEN 'High (27°C to 32°C)'
            WHEN air_temp > 32 THEN 'Very High (>32°C)'
            ELSE 'Unknown'
        END AS air_temp_category,
        humidity,
        CASE
            WHEN humidity < 30 THEN 'Low (<30%)'
            WHEN humidity >= 30 AND humidity < 60 THEN 'Moderate (30% to 60%)'
            WHEN humidity >= 60 AND humidity <= 80 THEN 'High (60% to 80%)'
            WHEN humidity > 80 THEN 'Very high (>80%)'
            ELSE 'Unknown'
        END AS humidity_category,
        pressure,
        CASE
            WHEN pressure < 990 THEN 'Low (<990 hPa)'
            WHEN pressure >= 990 AND pressure < 1015 THEN 'Moderate (990 to 1015 hPa)'
            WHEN pressure >= 1015 AND pressure <= 1025 THEN 'High (1015 to 1025 hPa)'
            WHEN pressure > 1025 THEN 'Very high (1020 to 1030 hPa)'
            ELSE 'Unknown'
        END AS pressure_category,
        rainfall_present,
        track_temp,
        CASE
            WHEN track_temp < 20 THEN 'Very Low (<20°C)'
            WHEN track_temp >= 20 AND track_temp < 30 THEN 'Low (20°C to 30°C)'
            WHEN track_temp >= 30 AND track_temp < 40 THEN 'Moderate (30°C to 40°C)'
            WHEN track_temp >= 40 AND track_temp <= 50 THEN 'High (40°C to 50°C)'
            WHEN track_temp > 50 THEN 'Very High (>50°C)'
            ELSE 'Unknown'
        END AS track_temp_category,
        wind_direction,
        wind_speed,
        CASE
            WHEN wind_speed < 5 THEN 'Very Low (<5 km/h)'
            WHEN wind_speed >= 5 AND wind_speed < 15 THEN 'Low (5 to 15 km/h)'
            WHEN wind_speed >= 15 AND wind_speed < 25 THEN 'Moderate (15 to 25 km/h)'
            WHEN wind_speed >= 25 AND wind_speed <= 35 THEN 'High (25 to 35 km/h)'
            WHEN wind_speed > 35 THEN 'Very High (>35 km/h)'
            ELSE 'Unknown'
        END AS wind_speed_category,
        event_date,
        event_name,
        event_type
    FROM clean_weather
)

SELECT * FROM categorized_weather
    );
  
  