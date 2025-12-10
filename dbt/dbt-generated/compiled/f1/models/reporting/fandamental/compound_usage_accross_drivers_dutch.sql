SELECT
  compound,
  COUNT(*) AS count
FROM "admexam2"."main"."Fundamental_1"
WHERE event_name = 'Dutch Grand Prix'
GROUP BY
  compound
ORDER BY
  compound ASC