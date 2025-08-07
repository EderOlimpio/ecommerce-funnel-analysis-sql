-- Conversion rate by product category: view → purchase

SELECT
  category_code,
  COUNT(*) FILTER (WHERE event_type = 'view') AS views,
  COUNT(*) FILTER (WHERE event_type = 'purchase') AS purchases,
  ROUND(
    COUNT(*) FILTER (WHERE event_type = 'purchase') * 100.0 /
    NULLIF(COUNT(*) FILTER (WHERE event_type = 'view'), 0),
    2
  ) AS conversion_rate_pct
FROM ecommerce_events
WHERE category_code IS NOT NULL
GROUP BY category_code
ORDER BY conversion_rate_pct DESC
LIMIT 15;
