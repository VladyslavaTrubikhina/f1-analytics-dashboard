
  
  create view "admexam2"."main"."tire_life_by_compound__dbt_tmp" as (
    SELECT
  compound,
  AVG(tire_life) AS avg_tire_life,
  AVG(EXTRACT(EPOCH FROM lap_duration)) AS avg_lap_duration
FROM "admexam2"."main"."Fundamental_1"
GROUP BY
  compound
ORDER BY
  compound ASC
  );
