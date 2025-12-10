
  
    
    

    create  table
      "admexam2"."main"."stg_session_results__dbt_tmp"
  
    as (
      WITH clean_session_results AS (
    SELECT 
        DriverNumber::INT as driver_number,
        Abbreviation::TEXT as driver_code,
        FullName::TEXT as full_name,
        DriverId::TEXT as driver_id,
        TeamName::TEXT as team_name,
        TeamColor::TEXT as team_color,
        TeamId::TEXT as team_id,
        HeadshotUrl::TEXT as headshot_url,
        CountryCode::TEXT as countryCode,
        Position::INT as position,
        ClassifiedPosition::TEXT as classified_position,
        GridPosition::INT as grid_position,
        
    CASE 
        WHEN Q1 IS NOT NULL AND Q1 != '' THEN 
            CAST(NULLIF(SPLIT_PART(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(Q1, 'P0DT', ''), 
                                'H', ':'), 
                            'M', ':'), 
                        'S', ''), 
                    '0:', ''),
                ':', 1), '') AS INT) * 60000
            +
            CAST(NULLIF(SPLIT_PART(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(Q1, 'P0DT', ''), 
                                'H', ':'), 
                            'M', ':'), 
                        'S', ''), 
                    '0:', ''),
                ':', 2), '') AS DOUBLE) * 1000
        ELSE NULL
    END
 as q1_millis,
        
    CASE 
        WHEN Q2 IS NOT NULL AND Q2 != '' THEN 
            CAST(NULLIF(SPLIT_PART(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(Q2, 'P0DT', ''), 
                                'H', ':'), 
                            'M', ':'), 
                        'S', ''), 
                    '0:', ''),
                ':', 1), '') AS INT) * 60000
            +
            CAST(NULLIF(SPLIT_PART(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(Q2, 'P0DT', ''), 
                                'H', ':'), 
                            'M', ':'), 
                        'S', ''), 
                    '0:', ''),
                ':', 2), '') AS DOUBLE) * 1000
        ELSE NULL
    END
 as q2_millis,
        
    CASE 
        WHEN Q3 IS NOT NULL AND Q3 != '' THEN 
            CAST(NULLIF(SPLIT_PART(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(Q3, 'P0DT', ''), 
                                'H', ':'), 
                            'M', ':'), 
                        'S', ''), 
                    '0:', ''),
                ':', 1), '') AS INT) * 60000
            +
            CAST(NULLIF(SPLIT_PART(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(Q3, 'P0DT', ''), 
                                'H', ':'), 
                            'M', ':'), 
                        'S', ''), 
                    '0:', ''),
                ':', 2), '') AS DOUBLE) * 1000
        ELSE NULL
    END
 as q3_millis,
        
    CASE 
        WHEN Time IS NOT NULL AND Time != '' THEN 
            CAST(NULLIF(SPLIT_PART(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(Time, 'P0DT', ''), 
                                'H', ':'), 
                            'M', ':'), 
                        'S', ''), 
                    '0:', ''),
                ':', 1), '') AS INT) * 60000
            +
            CAST(NULLIF(SPLIT_PART(
                    REPLACE(
                        REPLACE(
                            REPLACE(
                                REPLACE(
                                    REPLACE(Time, 'P0DT', ''), 
                                'H', ':'), 
                            'M', ':'), 
                        'S', ''), 
                    '0:', ''),
                ':', 2), '') AS DOUBLE) * 1000
        ELSE NULL
    END
 as time_millis,
        "Status"::TEXT as "status",
        Points::INT as points,
        CAST(
            SUBSTRING("date", 1, 4) || '-' || 
            SUBSTRING("date", 5, 2) || '-' || 
            SUBSTRING("date", 7, 2) 
            AS DATE
        ) AS event_date,
        "event"::TEXT AS event_name,
        "type"::TEXT AS event_type
    FROM "admexam2"."main"."session_results"
), 
formatted_session_results AS (
    SELECT * FROM clean_session_results
)

SELECT * FROM formatted_session_results
    );
  
  