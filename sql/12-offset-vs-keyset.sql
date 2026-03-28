-- 12-offset-vs-keyset.sql
-- Dwa podejścia do paginacji. Przy dużych tabelach OFFSET bardzo szybko boli.

-- Słabsza wersja.
SELECT ID, post_title
FROM wp_posts
WHERE post_type = 'product'
ORDER BY ID DESC
LIMIT 50 OFFSET 100000;

-- Lepsza wersja przy dużej skali: keyset pagination.
SELECT ID, post_title
FROM wp_posts
WHERE post_type = 'product'
  AND ID < 1234567
ORDER BY ID DESC
LIMIT 50;

-- Na co patrzeć:
-- 1. OFFSET zmusza DB do przeskakiwania przez dużą liczbę rekordów.
-- 2. Keyset pagination zwykle lepiej skaluje się w listingach i eksportach.
