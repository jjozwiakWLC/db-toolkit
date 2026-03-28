# Query Monitor – jak go sensownie używać

## Po co

Query Monitor bardzo dobrze sprawdza się wtedy, kiedy chcesz szybko zmapować problem na poziomie WordPressa, bez wchodzenia od razu w APM.

## Co sprawdzać najpierw

### 1. Najwolniejsze zapytania

Szukaj query, które:

- mają wysoki czas wykonania,
- powtarzają się wiele razy,
- pochodzą z jednego konkretnego hooka, pluginu albo template'u.

### 2. Duplicate queries

To często szybszy win niż sama optymalizacja jednego SQL-a.
Jeśli to samo query leci 100 razy w jednym requestcie, problemem bywa nie indeks, tylko architektura kodu.

### 3. Caller / komponent

To jest bardzo ważne. Nie wystarczy wiedzieć, że query jest wolne. Trzeba jeszcze wiedzieć, kto je wywołał.

### 4. HTTP API, hooks, transients, object cache

Czasem problem wygląda jak SQL, a faktycznie jest skutkiem:

- braku cache,
- złej kolejności hooków,
- zbyt częstych requestów zewnętrznych,
- ciężkich callbacków uruchamianych przy każdym page loadzie.

## Gdzie Query Monitor jest najlepszy

- lokalnie,
- na stagingu,
- przy debugowaniu konkretnego requestu,
- przy analizie panelu admina.

## Gdzie nie wystarczy

- przy problemach losowych,
- przy dużym ruchu produkcyjnym,
- gdy trzeba prześledzić trend w czasie,
- gdy problem dotyczy background jobs, workerów albo importów CLI.

## Dobra narracja do prezentacji

Query Monitor daje szybki, developerski podgląd na to, co WordPress robi w ramach pojedynczego requestu.
To świetne narzędzie do złapania problemu u źródła, ale nie zastępuje obserwowalności produkcyjnej.
