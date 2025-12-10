
  
    
    

    create  table
      "admexam2"."main"."test_distances__dbt_tmp"
  
    as (
      SELECT 
    test.test_id, 
    train.train_id, 
    train.pit_stops_count AS train_pit_stops_count,
    test.pit_stops_count AS test_pit_stops_count,
    
    SQRT(
        POWER(test.compound_num_n - train.compound_num_n, 2) +
        POWER(test.air_temp_num_n - train.air_temp_num_n, 2) +
        POWER(test.track_temp_num_n - train.track_temp_num_n, 2) +
        POWER(test.humidity_num_n - train.humidity_num_n, 2)
    )
 AS distance
FROM "admexam2"."main"."test_data_n" AS test
CROSS JOIN "admexam2"."main"."train_data_n" AS train
ORDER BY test.test_id, distance
    );
  
  