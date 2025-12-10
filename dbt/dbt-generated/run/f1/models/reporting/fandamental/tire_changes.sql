
  
  create view "admexam2"."main"."tire_changes__dbt_tmp" as (
    SELECT
  performance_band,
  track_temp_category,
  AVG(laps_on_tyres) AS avg
FROM "admexam2"."main"."Fundamental_2"
WHERE event_name = 'Dutch Grand Prix'
GROUP BY
  performance_band,
  track_temp_category
ORDER BY
  performance_band ASC,
  track_temp_category ASC
  );
