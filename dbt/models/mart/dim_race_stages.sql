WITH star AS (
    SELECT 
        ROW_NUMBER() OVER () AS id,
        race_stage
    FROM (
        SELECT DISTINCT race_stage
        FROM {{ ref("Fundamental_1") }}
    ) sub
)

SELECT * FROM star
