-- 04-orphaned-postmeta.sql
-- Szuka osieroconych rekordów w wp_postmeta.
-- To częsty efekt źle napisanych importerów, cleanupów albo ręcznych operacji na danych.

SELECT COUNT(*) AS orphaned_meta
FROM wp_postmeta pm
LEFT JOIN wp_posts p ON p.ID = pm.post_id
WHERE p.ID IS NULL;

-- Wersja z podglądem przykładowych rekordów.
SELECT pm.*
FROM wp_postmeta pm
LEFT JOIN wp_posts p ON p.ID = pm.post_id
WHERE p.ID IS NULL
LIMIT 100;

-- Na co patrzeć:
-- 1. Jeśli liczba jest duża, masz bałagan danych i niepotrzebny balast w tabeli.
-- 2. Zanim cokolwiek usuniesz, sprawdź skąd te rekordy się biorą.
