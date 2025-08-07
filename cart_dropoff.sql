-- Cart → Purchase conversion by category

SELECT
  category_code,
  COUNT(*) FILTER (WHERE event_type = 'cart') AS carts,
  COUNT(*) FILTER (WHERE event_type = 'purchase') AS purchases,
  ROUND(
    COUNT(*) FILTER (WHERE event_type = 'purchase') * 100.0 /
    NULLIF(COUNT(*) FILTER (WHERE event_type = 'cart'), 0),
    2
  ) AS cart_to_purchase_pct
FROM ecommerce_events
WHERE category_code IS NOT NULL
GROUP BY category_code
ORDER BY cart_to_purchase_pct ASC
LIMIT 15;


-- Cart → Purchase conversion by brand

SELECT
  brand,
  COUNT(*) FILTER (WHERE event_type = 'cart') AS carts,
  COUNT(*) FILTER (WHERE event_type = 'purchase') AS purchases,
  ROUND(
    COUNT(*) FILTER (WHERE event_type = 'purchase') * 100.0 /
    NULLIF(COUNT(*) FILTER (WHERE event_type = 'cart'), 0),
    2
  ) AS cart_to_purchase_pct
FROM ecommerce_events
WHERE brand IS NOT NULL
GROUP BY brand
HAVING COUNT(*) FILTER (WHERE event_type = 'cart') > 100
ORDER BY cart_to_purchase_pct ASC
LIMIT 15;
