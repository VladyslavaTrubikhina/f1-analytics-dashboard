WITH star AS (
    SELECT 
        ROW_NUMBER() OVER (ORDER BY driver_code ASC) AS id,
        driver_code
    FROM (
        SELECT DISTINCT driver_code
        FROM {{ ref("stg_laps") }}
    ) sub
)

SELECT * FROM star
