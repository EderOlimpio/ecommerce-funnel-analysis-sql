-- Conversion rates by hour of day

SELECT
  EXTRACT(HOUR FROM event_time) AS hour_of_day,
  COUNT(*) FILTER (WHERE event_type = 'view') AS views,
  COUNT(*) FILTER (WHERE event_type = 'purchase') AS purchases,
  ROUND(
    COUNT(*) FILTER (WHERE event_type = 'purchase') * 100.0 /
    NULLIF(COUNT(*) FILTER (WHERE event_type = 'view'), 0),
    2
  ) AS conversion_rate_pct
FROM ecommerce_events
GROUP BY hour_of_day
ORDER BY hour_of_day;


-- Conversion rates by day of week (name)

SELECT
  TO_CHAR(event_time, 'Day') AS day_of_week,
  COUNT(*) FILTER (WHERE event_type = 'view') AS views,
  COUNT(*) FILTER (WHERE event_type = 'purchase') AS purchases,
  ROUND(
    COUNT(*) FILTER (WHERE event_type = 'purchase') * 100.0 /
    NULLIF(COUNT(*) FILTER (WHERE event_type = 'view'), 0),
    2
  ) AS conversion_rate_pct
FROM ecommerce_events
GROUP BY day_of_week
ORDER BY conversion_rate_pct DESC;
