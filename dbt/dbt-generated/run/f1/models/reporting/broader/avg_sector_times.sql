
  
  create view "admexam2"."main"."avg_sector_times__dbt_tmp" as (
    WITH lap_data AS (
  SELECT
    FLOOR(lap_number / 10.0) * 10.0 AS lap_number_bin,
    sector_1_seconds,
    sector_2_seconds,
    sector_3_seconds
  FROM "admexam2"."main"."Broader_US"
  WHERE event_name = 'Dutch Grand Prix'
)

SELECT
  lap_number_bin AS lap_number,
  AVG(sector_1_seconds) AS avg,
  AVG(sector_2_seconds) AS avg_2,
  AVG(sector_3_seconds) AS avg_3
FROM lap_data
GROUP BY lap_number_bin
ORDER BY lap_number_bin ASC
  );
