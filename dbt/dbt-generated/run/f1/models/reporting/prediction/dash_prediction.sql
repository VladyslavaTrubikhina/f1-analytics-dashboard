
  
  create view "admexam2"."main"."dash_prediction__dbt_tmp" as (
    SELECT 
    test_id,
    train_id,
    train_pit_stops_count,
    test_pit_stops_count,
    number_of_votes,
    CASE 
        WHEN train_pit_stops_count = test_pit_stops_count THEN 'Correct'
        ELSE 'Incorrect'
    END AS prediction_result
FROM "admexam2"."main"."test_predictions"
  );
