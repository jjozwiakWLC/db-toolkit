-- 02-top-postmeta-keys.sql
-- Pokazuje najczęściej występujące meta_key w wp_postmeta.
-- Przy dużych bazach to często od razu pokazuje, które pluginy lub integracje produkują najwięcej danych.

SELECT
  meta_key,
  COUNT(*) AS total_rows
FROM wp_postmeta
GROUP BY meta_key
ORDER BY total_rows DESC
LIMIT 100;

-- Na co patrzeć:
-- 1. Meta klucze od synców, cache, feedów i integracji.
-- 2. Meta klucze, które są bardzo liczne i jednocześnie używane w filtrach.
-- 3. Klucze techniczne, które być może powinny siedzieć w custom table.
