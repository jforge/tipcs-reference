SELECT
  date_bin(interval '1 minute', time, timestamp '1970-01-01T00:00:00Z') AS bucket,
  count(*) AS events
FROM game_events
WHERE $__timeFilter(time)
GROUP BY bucket
ORDER BY bucket
