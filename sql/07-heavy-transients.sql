-- 07-heavy-transients.sql
-- Największe transienty w wp_options.
-- Dobre do wyłapania pseudo-cache'y, które w praktyce tylko pompują tabelę options.

SELECT
  option_name,
  ROUND(LENGTH(option_value) / 1024, 2) AS size_kb
FROM wp_options
WHERE option_name LIKE '_transient_%'
ORDER BY LENGTH(option_value) DESC
LIMIT 100;

-- Na co patrzeć:
-- 1. Czy ktoś nie trzyma dużych payloadów w transientach.
-- 2. Czy transienty nie zastępują sensownej strategii cache.
