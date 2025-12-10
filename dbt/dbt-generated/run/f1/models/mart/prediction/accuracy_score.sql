
  
    
    

    create  table
      "admexam2"."main"."accuracy_score__dbt_tmp"
  
    as (
      WITH count_predictions AS (
    SELECT
        *,
        CASE
            WHEN train_pit_stops_count = test_pit_stops_count THEN 1 ELSE 0
        END AS correctness
    FROM "admexam2"."main"."test_predictions"
)

SELECT ROUND(AVG(correctness) * 100, 1) AS accuracy FROM count_predictions
    );
  
  