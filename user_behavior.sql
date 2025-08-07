-- Funnel events per user

SELECT
  user_id,
  COUNT(*) FILTER (WHERE event_type = 'view') AS views,
  COUNT(*) FILTER (WHERE event_type = 'cart') AS carts,
  COUNT(*) FILTER (WHERE event_type = 'purchase') AS purchases
FROM ecommerce_events
GROUP BY user_id
ORDER BY purchases DESC
LIMIT 20;


-- Cart abandoners: users who added to cart but never purchased

WITH user_events AS (
  SELECT
    user_id,
    COUNT(*) FILTER (WHERE event_type = 'cart') AS carts,
    COUNT(*) FILTER (WHERE event_type = 'purchase') AS purchases
  FROM ecommerce_events
  GROUP BY user_id
)

SELECT *
FROM user_events
WHERE carts > 0 AND purchases = 0
ORDER BY carts DESC
LIMIT 20;


-- Repeat buyers (users with 2 or more purchases)

SELECT user_id, COUNT(*) AS purchase_count
FROM ecommerce_events
WHERE event_type = 'purchase'
GROUP BY user_id
HAVING COUNT(*) >= 2
ORDER BY purchase_count DESC
LIMIT 20;
