SELECT
  track_temp_category,
  compound,
  AVG(tire_life) AS avg
FROM {{ ref("Fundamental_1") }}
GROUP BY
  track_temp_category,
  compound
ORDER BY
  track_temp_category ASC,
  compound ASC