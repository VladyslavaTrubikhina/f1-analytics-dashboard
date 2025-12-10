
  
  create view "admexam2"."main"."median_compounds_dutch__dbt_tmp" as (
    SELECT
    compound,
    COUNT(*) AS count
FROM "admexam2"."main"."Fundamental_1"
WHERE event_name = 'Dutch Grand Prix'
  AND performance_band = 'Median'
GROUP BY
 compound
ORDER BY
 compound ASC
  );
