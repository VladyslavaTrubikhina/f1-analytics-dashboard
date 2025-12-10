WITH star AS (
    SELECT 
        ROW_NUMBER() OVER () AS id,
        race_stage
    FROM (
        SELECT DISTINCT race_stage
        FROM "admexam2"."main"."Fundamental_1"
    ) sub
)

SELECT * FROM star