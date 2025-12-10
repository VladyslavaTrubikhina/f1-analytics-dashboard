
  
  create view "admexam2"."main"."sector_deltas__dbt_tmp" as (
    SELECT
  event_name,
  sector_2_seconds - sector_1_seconds AS sector_1_2_delta,
  sector_3_seconds - sector_2_seconds AS sector_2_3_delta,
  lap_number,
  lap_time_seconds,
  track_temp_category,
  compound
FROM "admexam2"."main"."Broader_US"
WHERE
  event_name = 'Dutch Grand Prix'
  );
