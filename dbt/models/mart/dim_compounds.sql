WITH star AS (
    SELECT 
        ROW_NUMBER() OVER () AS id,
        compound
    FROM (
        SELECT DISTINCT compound
        FROM {{ ref("stg_laps") }}
    ) sub
)

SELECT * FROM star
