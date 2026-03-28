# EXPLAIN – szybka ściąga

## Po co to robić

`EXPLAIN` pokazuje, jak MySQL planuje wykonać zapytanie. To nie jest jeszcze pełna prawda o czasie wykonania, ale bardzo dobrze pokazuje, czy query ma szansę działać sensownie przy dużej skali.

## Najważniejsze kolumny

### type

To jeden z najważniejszych sygnałów.

- `const` – bardzo dobrze
- `eq_ref` – bardzo dobrze
- `ref` – zazwyczaj dobrze
- `range` – często dobrze
- `index` – bywa średnio
- `ALL` – czerwone światło, zwykle pełny skan tabeli

### possible_keys

Lista indeksów, które optimizer rozważa.

### key

Indeks, który został faktycznie użyty.
Jeśli tutaj masz `NULL`, to często znaczy, że zapytanie nie używa sensownie indeksu.

### rows

Szacowana liczba rekordów do sprawdzenia.
Przy dużych tabelach ta liczba szybko pokazuje, czy query ma szansę się skompromitować.

### Extra

Najczęściej warto zwracać uwagę na:

- `Using temporary`
- `Using filesort`
- `Using where`

Same w sobie nie zawsze oznaczają tragedię, ale przy dużych zbiorach często są sygnałem ostrzegawczym.

## Co zwykle boli w WordPressie

- joiny z `wp_postmeta`
- filtrowanie po `meta_value`
- sortowanie po `meta_value`
- kilka `meta_query` naraz
- `LIKE '%fraza%'`
- duży `OFFSET`

## Dobra praktyka

Nie analizuj tylko samego SQL-a. Zawsze patrz razem na:

- wynik `EXPLAIN`
- realny czas wykonania
- liczbę wywołań
- kontekst w aplikacji, np. WP admin, frontend, cron, import
