
  
    
    

    create  table
      "admexam2"."main"."train_data__dbt_tmp"
  
    as (
      WITH train_dataset AS (
    SELECT * FROM "admexam2"."main"."randomize_data"
    WHERE random_val <= 0.8
)

SELECT * FROM train_dataset
ORDER BY event_date DESC, position ASC
    );
  
  