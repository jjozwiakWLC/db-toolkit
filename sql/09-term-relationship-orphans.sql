-- 09-term-relationship-orphans.sql
-- Szuka osieroconych relacji w term_relationships.

SELECT COUNT(*) AS orphaned_term_relationships
FROM wp_term_relationships tr
LEFT JOIN wp_posts p ON p.ID = tr.object_id
WHERE p.ID IS NULL;

-- Podgląd przykładowych rekordów.
SELECT tr.*
FROM wp_term_relationships tr
LEFT JOIN wp_posts p ON p.ID = tr.object_id
WHERE p.ID IS NULL
LIMIT 100;

-- Na co patrzeć:
-- 1. Skutek źle przeprowadzonych delete'ów.
-- 2. Problem szczególnie częsty po migracjach i ręcznych cleanupach.
