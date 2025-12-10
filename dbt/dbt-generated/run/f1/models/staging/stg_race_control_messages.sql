
  
    
    

    create  table
      "admexam2"."main"."stg_race_control_messages__dbt_tmp"
  
    as (
      WITH clean_race_control_messages AS (
    SELECT
        "Time"::TIMESTAMP as "time",
        Category::TEXT as message_category,
        "Message"::TEXT as "message",
        "Status"::TEXT as "status",
        Flag::TEXT as flag,
        Scope::TEXT as scope,
        Sector::INT as sector,
        RacingNumber::INT as racing_number,
        Lap::INT as lap,
        "event" as event_name,
        "type" as event_type
    FROM "admexam2"."main"."race_control_messages"
    WHERE "message" IS NOT NULL
), 
formatted_race_control_messages AS (
    SELECT * FROM clean_race_control_messages
)

SELECT * FROM formatted_race_control_messages
    );
  
  