
  
    
    

    create  table
      "admexam2"."main"."test_data__dbt_tmp"
  
    as (
      WITH test_dataset AS (
    SELECT * FROM "admexam2"."main"."randomize_data"
    WHERE random_val > 0.8
)

SELECT *
FROM test_dataset
ORDER BY event_date DESC, position ASC
    );
  
  