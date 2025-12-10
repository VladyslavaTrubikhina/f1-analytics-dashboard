
  
    
    

    create  table
      "admexam2"."main"."test_predictions__dbt_tmp"
  
    as (
      WITH all_neighbours AS (
    SELECT 
        *,
        ROW_NUMBER() OVER(PARTITION BY test_id ORDER BY distance) AS rating
    FROM "admexam2"."main"."test_distances"
    ORDER BY test_id
), nearest_neighbours AS (
    SELECT * FROM all_neighbours
    WHERE rating <= 3
), votes AS (
    SELECT 
        test_id, 
        train_id,
        train_pit_stops_count, 
        test_pit_stops_count,
        COUNT(train_pit_stops_count) AS number_of_votes
    FROM nearest_neighbours
    GROUP BY train_id, test_id, test_pit_stops_count, train_pit_stops_count
    ORDER BY test_id, number_of_votes DESC
)

SELECT * FROM votes
WHERE number_of_votes = (
    SELECT MAX(number_of_votes) 
    FROM votes
    WHERE test_id = votes.test_id
)
    );
  
  