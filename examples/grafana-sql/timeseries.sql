SELECT
  time,
  latency_ms,
  player_id
FROM game_events
WHERE $__timeFilter(time)
ORDER BY time
