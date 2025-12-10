WITH randomized AS (
    SELECT
        *,
        random() AS random_val
    FROM {{ ref("Prediction_US") }}
)

SELECT * from randomized
ORDER BY event_date DESC, position ASC
