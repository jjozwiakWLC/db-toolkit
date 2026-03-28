-- 11-explain-postmeta-lookup.sql
-- Przykład EXPLAIN dla typowego lookupu po meta_key i meta_value.
-- To jest dobry punkt startowy do rozmowy o tym, czy query idzie po indeksie, czy robi skan.

EXPLAIN
SELECT p.ID
FROM wp_posts p
INNER JOIN wp_postmeta pm ON p.ID = pm.post_id
WHERE p.post_type = 'product'
  AND p.post_status = 'publish'
  AND pm.meta_key = '_sku'
  AND pm.meta_value = 'ABC-123';

-- Jak czytać podstawowe kolumny:
-- type:
--   const / ref / range = zwykle OK
--   ALL = źle, bo zwykle oznacza pełny skan
--
-- possible_keys:
--   jakie indeksy optimizer bierze pod uwagę
--
-- key:
--   którego indeksu faktycznie użył
--
-- rows:
--   ile wierszy przewiduje do sprawdzenia
--
-- Extra:
--   Using temporary / Using filesort / Using where potrafią dać ważne wskazówki
