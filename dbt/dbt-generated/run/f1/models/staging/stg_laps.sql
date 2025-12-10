
  
    
    

    create  table
      "admexam2"."main"."stg_laps__dbt_tmp"
  
    as (
      WITH clean_laps AS (
    SELECT 
        Driver::TEXT as driver_code,
        DriverNumber::INT as driver_number,
        LapTime::INTERVAL as lap_duration,
        LapNumber::INT as lap_number, 
        Stint::INT as stint,
        PitOutTime::INTERVAL as pit_out_time,
        PitInTime::INTERVAL as pit_in_time,
        Sector1Time::INTERVAL as sector_1_time,
        Sector1SessionTime::INTERVAL as sector_1_session_time,
        Sector2Time::INTERVAL as sector_2_time,
        Sector2SessionTime::INTERVAL as sector_2_session_time,
        Sector3Time::INTERVAL as sector_3_time,
        Sector3SessionTime::INTERVAL as sector_3_session_time,
        SpeedI1::INT as speed_i_1,
        SpeedI2::INT as speed_i_2,
        SpeedFL::INT as speed_fl,
        SpeedST::INT as speed_st,
        IsPersonalBest::BOOLEAN as is_personal_best,
        Compound::TEXT as compound,
        TyreLife::INT as tire_life,
        FreshTyre::BOOLEAN as is_fresh_tire,
        Team::TEXT as team_name,
        LapStartTime::INTERVAL as lap_start_time,
        LapStartDate::TIMESTAMP as lap_start_date,
        TrackStatus::INT as track_status, 
        Position::INT as position,
        Deleted::BOOLEAN as deleted,
        DeletedReason::TEXT as deleted_reason,
        FastF1Generated::BOOLEAN as fast_f1_generated,
        IsAccurate::BOOLEAN as is_accurate,
        "event"::TEXT as event_name, 
        "type"::TEXT as event_type,
        CAST(
            SUBSTRING("date", 1, 4) || '-' || 
            SUBSTRING("date", 5, 2) || '-' || 
            SUBSTRING("date", 7, 2) 
            AS DATE
        ) AS event_date,
    FROM "admexam2"."main"."laps"
), 
formatted_laps AS (
    SELECT * FROM clean_laps
)

SELECT * FROM formatted_laps
WHERE compound IS NOT NULL
    AND lap_start_date IS NOT NULL
    AND lap_duration IS NOT NULL
    AND tire_life IS NOT NULL
    );
  
  