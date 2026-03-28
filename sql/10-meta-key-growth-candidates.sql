-- 10-meta-key-growth-candidates.sql
-- Szybki widok na meta_key, które są jednocześnie liczne i potencjalnie kandydatami do osobnej tabeli.
-- Nie pokazuje wszystkiego automatycznie, ale daje dobry materiał do rozmowy architektonicznej.

SELECT
  meta_key,
  COUNT(*) AS total_rows,
  COUNT(DISTINCT post_id) AS distinct_posts
FROM wp_postmeta
GROUP BY meta_key
HAVING COUNT(*) > 10000
ORDER BY total_rows DESC
LIMIT 100;

-- Na co patrzeć:
-- 1. Klucze techniczne używane do filtrowania, sortowania, raportowania.
-- 2. Dane integracyjne typu external_id, sync_state, warehouse_id, status_source.
-- 3. Miejsca, gdzie postmeta przestaje być wygodnym kompromisem, a zaczyna być kosztem.
