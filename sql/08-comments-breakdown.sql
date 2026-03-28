-- 08-comments-breakdown.sql
-- Rozkład komentarzy po statusach i typach.
-- Przy dużych serwisach albo sklepach komentarze i pingbacki potrafią nieźle napompować tabelę.

SELECT
  comment_approved,
  comment_type,
  COUNT(*) AS total
FROM wp_comments
GROUP BY comment_approved, comment_type
ORDER BY total DESC;

-- Na co patrzeć:
-- 1. Spam i trash.
-- 2. Nietypowe typy komentarzy generowane przez pluginy.
