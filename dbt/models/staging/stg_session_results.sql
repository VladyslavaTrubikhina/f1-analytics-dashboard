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
        {{ iso_duration_to_millis('Q1') }} as q1_millis,
        {{ iso_duration_to_millis('Q2') }} as q2_millis,
        {{ iso_duration_to_millis('Q3') }} as q3_millis,
        {{ iso_duration_to_millis('Time') }} as time_millis,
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
    FROM {{ source('adm', 'session_results') }}
), 
formatted_session_results AS (
    SELECT * FROM clean_session_results
)

SELECT * FROM formatted_session_results
