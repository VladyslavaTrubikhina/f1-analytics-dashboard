WITH test_dataset AS (
    SELECT * FROM {{ ref("randomize_data") }}
    WHERE random_val > 0.8
)

SELECT *
FROM test_dataset
ORDER BY event_date DESC, position ASC