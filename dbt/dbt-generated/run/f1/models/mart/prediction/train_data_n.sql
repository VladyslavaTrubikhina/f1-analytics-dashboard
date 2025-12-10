
  
    
    

    create  table
      "admexam2"."main"."train_data_n__dbt_tmp"
  
    as (
      SELECT
    ROW_NUMBER() OVER() as train_id,
    
    (
        (compound_num - (SELECT MIN(compound_num) FROM "admexam2"."main"."train_data"))
        /
        (SELECT MAX(compound_num) FROM "admexam2"."main"."train_data") 
        -
        (SELECT MIN(compound_num) FROM "admexam2"."main"."train_data")
    )
 AS compound_num_n,
    compound_num,
    
    (
        (air_temp - (SELECT MIN(air_temp) FROM "admexam2"."main"."train_data"))
        /
        (SELECT MAX(air_temp) FROM "admexam2"."main"."train_data") 
        -
        (SELECT MIN(air_temp) FROM "admexam2"."main"."train_data")
    )
 AS air_temp_num_n,
    air_temp,
    
    (
        (track_temp - (SELECT MIN(track_temp) FROM "admexam2"."main"."train_data"))
        /
        (SELECT MAX(track_temp) FROM "admexam2"."main"."train_data") 
        -
        (SELECT MIN(track_temp) FROM "admexam2"."main"."train_data")
    )
 AS track_temp_num_n,
    track_temp,
    
    (
        (humidity - (SELECT MIN(humidity) FROM "admexam2"."main"."train_data"))
        /
        (SELECT MAX(humidity) FROM "admexam2"."main"."train_data") 
        -
        (SELECT MIN(humidity) FROM "admexam2"."main"."train_data")
    )
 AS humidity_num_n,
    humidity,
    pit_stops_count
FROM "admexam2"."main"."train_data"
    );
  
  