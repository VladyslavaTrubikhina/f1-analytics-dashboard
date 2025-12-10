SELECT 
    test.test_id, 
    train.train_id, 
    train.pit_stops_count AS train_pit_stops_count,
    test.pit_stops_count AS test_pit_stops_count,
    {{ calculate_distance('test', 'train') }} AS distance
FROM {{ ref("test_data_n") }} AS test
CROSS JOIN {{ ref("train_data_n") }} AS train
ORDER BY test.test_id, distance
