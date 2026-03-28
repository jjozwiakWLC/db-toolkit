-- 06-post-type-status-breakdown.sql
-- Rozkład rekordów po post_type i post_status.
-- Bardzo przydatne przy analizie śmieci w bazie: drafty, revisiony, trash, auto-drafty, stare ordery.

SELECT
  post_type,
  post_status,
  COUNT(*) AS total
FROM wp_posts
GROUP BY post_type, post_status
ORDER BY total DESC;

-- Na co patrzeć:
-- 1. Czy revisions nie urosły za bardzo.
-- 2. Czy nie zalega dużo trash/draft/auto-draft.
-- 3. Czy ordery, attachmenty albo custom post type nie dominują całej tabeli.
