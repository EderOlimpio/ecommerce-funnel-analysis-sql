-- Funnel overview: views, carts, purchases and conversion rates

WITH counts AS (
  SELECT
    COUNT(*) FILTER (WHERE event_type = 'view') AS views,
    COUNT(*) FILTER (WHERE event_type = 'cart') AS carts,
    COUNT(*) FILTER (WHERE event_type = 'purchase') AS purchases
  FROM ecommerce_events
)

SELECT
  views,
  carts,
  purchases,
  ROUND(carts * 100.0 / views, 2) AS view_to_cart_pct,
  ROUND(purchases * 100.0 / carts, 2) AS cart_to_purchase_pct,
  ROUND(purchases * 100.0 / views, 2) AS view_to_purchase_pct
FROM counts;
