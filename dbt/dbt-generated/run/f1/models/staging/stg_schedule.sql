
  
    
    

    create  table
      "admexam2"."main"."stg_schedule__dbt_tmp"
  
    as (
      WITH clean_schedule AS (
    SELECT 
        RoundNumber::INT as round_number,
        Country::TEXT as country,
        OfficialEventName::TEXT as official_event_name,
        EventName::TEXT as event_name,
        EventDate::DATE as event_date,
        EventFormat::TEXT as event_format,
        TotalLaps::INT as total_laps,
        Session1::TEXT as session_1,
        Session1DateUtc::TIMESTAMP as session_1_date_utc,
        Session2::TEXT as session_2,
        Session2DateUtc::TIMESTAMP as session_2_date_utc,
        Session3::TEXT as session_3,
        Session3DateUtc::TIMESTAMP as session_3_date_utc,
        Session4::TEXT as session_4,
        Session4DateUtc::TIMESTAMP as session_4_date_utc,
        Session5::TEXT as session_5,
        Session5DateUtc::TIMESTAMP as session_5_date_utc
    FROM "admexam2"."main"."schedule"
), 
formatted_schedule AS (
    SELECT * FROM clean_schedule
)

SELECT * FROM formatted_schedule
    );
  
  