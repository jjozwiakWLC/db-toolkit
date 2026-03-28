-- 03-autoload-options.sql
-- Pokazuje największe opcje z autoload=yes.
-- To jest klasyk przy wolnym TTFB i ciężkim bootstrapie WordPressa.

SELECT
  option_name,
  ROUND(LENGTH(option_value) / 1024, 2) AS size_kb
FROM wp_options
WHERE autoload = 'yes'
ORDER BY LENGTH(option_value) DESC
LIMIT 50;

-- Łączny rozmiar autoloaded options.
SELECT
  ROUND(SUM(LENGTH(option_value)) / 1024 / 1024, 2) AS autoload_mb
FROM wp_options
WHERE autoload = 'yes';

-- Na co patrzeć:
-- 1. Jedna gigantyczna opcja potrafi spowolnić każdy request.
-- 2. Szczególnie podejrzane są cache-blob-y, transienty i ustawienia builderów.
