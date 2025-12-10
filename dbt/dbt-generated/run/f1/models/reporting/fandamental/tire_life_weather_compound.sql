
  
  create view "admexam2"."main"."tire_life_weather_compound__dbt_tmp" as (
    SELECT
  track_temp_category,
  compound,
  AVG(tire_life) AS avg
FROM "admexam2"."main"."Fundamental_1"
GROUP BY
  track_temp_category,
  compound
ORDER BY
  track_temp_category ASC,
  compound ASC
  );
