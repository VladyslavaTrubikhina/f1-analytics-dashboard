
  
    
    

    create  table
      "admexam2"."main"."stg_car_data__dbt_tmp"
  
    as (
      WITH clean_car_data AS (
    SELECT 
        "unnamed: 0" as "number",
        "Date"::TIMESTAMP as "date",
        RPM::INT as rpm,
        speed::int as speed,
        nGear::INT as n_gear,
        Throttle::INT as throttle_number,
        Brake::BOOLEAN as brake,
        DRS::INT as drs,
        Source::TEXT as source,
        "Time"::INTERVAL as session_duration,
        DriverNumber::INT as driver_number,
        "event"::TEXT as event_name,
        "type"::Text as event_type
    FROM "admexam2"."main"."car_data"
), 
formatted_car_data AS (
    SELECT * FROM clean_car_data
    WHERE "number" IS NOT NULL
)

SELECT * FROM formatted_car_data
    );
  
  