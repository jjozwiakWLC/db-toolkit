# DB Toolkit for WordPress large databases

To jest gotowy zestaw snippetów SQL i krótkich helperów opisowych do pracy z dużymi bazami danych w WordPressie.

## Cel repo

Ten zestaw ma pomóc szybko odpowiedzieć na pytania:

- które tabele ważą najwięcej,
- które `meta_key` dominują w `wp_postmeta`,
- czy `autoload=yes` w `wp_options` nie jest już problemem,
- czy mamy osierocone rekordy,
- czy duplikujemy meta bez sensu,
- które zapytania warto sprawdzić przez `EXPLAIN`,
- jak podejść do diagnozy przez Query Monitor i New Relic.

## Ważne uwagi

- Domyślnie przykłady używają prefiksu `wp_`. Jeśli projekt ma inny prefiks, trzeba go podmienić.
- Część zapytań może być kosztowna na bardzo dużych bazach. Najpierw uruchamiaj je na stagingu albo na read replica.
- To nie są skrypty "napraw wszystko". To jest toolbox diagnostyczny.
- Zanim usuniesz dane, zrób backup.

## Proponowana struktura

- `sql/` – zapytania SQL do diagnozy
- `helpers/` – krótkie opisy jak interpretować wyniki i czego szukać

## Jak z tego korzystać

Najlepiej zacząć od tej kolejności:

1. `01-table-sizes.sql`
2. `02-top-postmeta-keys.sql`
3. `03-autoload-options.sql`
4. `04-orphaned-postmeta.sql`
5. `11-explain-postmeta-lookup.sql`

Dzięki temu szybko złapiesz ogólny obraz i przejdziesz od objawów do konkretnego query.
