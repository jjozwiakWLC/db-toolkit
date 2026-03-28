-- 01-table-sizes.sql
-- Pokazuje, które tabele zajmują najwięcej miejsca.
-- Dobry punkt startowy przy każdej analizie dużej bazy WordPressa.

SELECT
  table_name,
  table_rows,
  ROUND(data_length / 1024 / 1024, 2) AS data_mb,
  ROUND(index_length / 1024 / 1024, 2) AS index_mb,
  ROUND((data_length + index_length) / 1024 / 1024, 2) AS total_mb
FROM information_schema.TABLES
WHERE table_schema = DATABASE()
ORDER BY (data_length + index_length) DESC;

-- Na co patrzeć:
-- 1. Czy wp_postmeta nie dominuje za bardzo względem reszty.
-- 2. Czy wp_options nie jest podejrzanie duże.
-- 3. Czy problem leży w core tables, czy raczej w tabelach pluginów.
