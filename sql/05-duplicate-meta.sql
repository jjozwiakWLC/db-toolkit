-- 05-duplicate-meta.sql
-- Szuka duplikatów meta_key w obrębie jednego post_id.
-- Nie każdy duplikat jest błędem, ale wiele z nich to sygnał złego modelowania danych.

SELECT
  post_id,
  meta_key,
  COUNT(*) AS duplicates
FROM wp_postmeta
GROUP BY post_id, meta_key
HAVING COUNT(*) > 1
ORDER BY duplicates DESC
LIMIT 100;

-- Na co patrzeć:
-- 1. Czy nie duplikujesz technicznych flag i statusów.
-- 2. Czy plugin nie dopisuje w kółko tego samego meta zamiast aktualizować.
