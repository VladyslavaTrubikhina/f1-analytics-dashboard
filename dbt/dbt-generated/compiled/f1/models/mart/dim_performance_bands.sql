WITH star AS (
    SELECT 
        ROW_NUMBER() OVER () AS id,
        performance_band
    FROM (
        SELECT DISTINCT performance_band
        FROM "admexam2"."main"."Fundamental_1"
    ) sub
)

SELECT * FROM star