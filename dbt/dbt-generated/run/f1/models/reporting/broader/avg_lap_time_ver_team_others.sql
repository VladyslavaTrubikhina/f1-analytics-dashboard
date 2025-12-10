
  
  create view "admexam2"."main"."avg_lap_time_ver_team_others__dbt_tmp" as (
    SELECT
  DATE_TRUNC('year', event_date) AS event_date,
  AVG(lap_time_seconds) AS avg,
  AVG(
    other_cars_avg_lap_time_seconds
  ) AS avg_2,
  AVG(team_avg_lap_time_seconds) AS avg_3
FROM "admexam2"."main"."Broader_US"
WHERE
  event_name = 'Dutch Grand Prix'
GROUP BY
  DATE_TRUNC('year', event_date)
ORDER BY
  DATE_TRUNC('year', event_date) ASC
  );
