WITH randomized AS (
    SELECT
        *,
        random() AS random_val
    FROM "admexam2"."main"."Prediction_US"
)

SELECT * from randomized
ORDER BY event_date DESC, position ASC