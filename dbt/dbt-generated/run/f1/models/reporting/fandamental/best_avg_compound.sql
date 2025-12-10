
  
  create view "admexam2"."main"."best_avg_compound__dbt_tmp" as (
    SELECT
  compound,
  best_lap_time_seconds,
  avg_lap_time_seconds
FROM "admexam2"."main"."Fundamental_3"
WHERE track_temp_category = 'High (40°C to 50°C)'
  OR track_temp_category = 'Low (20°C to 30°C)'
  OR track_temp_category = 'Moderate (30°C to 40°C)'
  OR track_temp_category = 'Very High (>50°C)'
  OR track_temp_category = 'Very Low (<20°C)'
  );
