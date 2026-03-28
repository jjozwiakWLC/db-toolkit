# New Relic – jak o nim mówić w kontekście WordPressa

## Po co

New Relic jest dobry wtedy, kiedy chcesz wyjść poza pojedynczy request i zobaczyć system jako całość.

## Co pokazywać na prezentacji

### 1. Transactions

Które endpointy albo akcje są najwolniejsze:

- frontend,
- wp-admin,
- AJAX,
- REST API,
- cron,
- CLI jobs, jeśli są raportowane.

### 2. Database time

Ile czasu request spędza realnie w bazie.
To pomaga oddzielić problem SQL od problemów PHP, sieci albo zewnętrznych API.

### 3. Throughput i Apdex

Dobrze pokazuje, czy problem jest incydentalny, czy systemowy.

### 4. Traces

Przy najwolniejszych transakcjach możesz zejść niżej i zobaczyć, gdzie dokładnie request się wykłada.

### 5. External services

W WordPressie czasem winna nie jest sama baza, tylko integracja z zewnętrznym systemem, która blokuje request i przykrywa prawdziwy problem.

## Jak to zestawić z Query Monitor

Najprostszy przekaz:

- Query Monitor odpowiada na pytanie: co dzieje się w tym jednym requestcie?
- New Relic odpowiada na pytanie: co boli system jako całość i kiedy boli najmocniej?

## Dobra narracja do slajdu

Jeśli Query Monitor jest lupą developera, to New Relic jest mapą pola walki.
Jedno pomaga złapać szczegół, drugie pomaga zrozumieć priorytety.
