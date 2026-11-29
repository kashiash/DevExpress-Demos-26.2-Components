# AI w MainDemo EF Core

Ta dokumentacja opisuje wariant `XAF/MainDemo.NET.EFCore/CS/MainDemo.Blazor.Server`. Aplikacja używa `IChatClient` zgodnego z OpenAI i konfigurowalnej bramki LiteLLM. Nazwy hostów, klucze, modele dostawców i connection stringi pochodzą ze środowiska wdrożenia.

## Animowany przepływ

![Animowany przepływ AI przez routing bramki, ochronę danych, model, narzędzia XAF i telemetrię](assets/ai-flow.gif)

[Otwórz pełny animowany diagram](ai-flow.html). W obecnym kodzie odpowiedź modelu jest buforowana do kontroli guardrails; widoczny postęp dotyczy wykonania narzędzi.

## Konfiguracja

| Ustawienie | Znaczenie | Przykład |
| --- | --- | --- |
| `LiteLLM:BaseUrl` | Bazowy adres API zgodnego z OpenAI, z `/v1` | `https://<adres-bramki>/v1` |
| `LiteLLM:ApiKey` lub `LiteLLM:ApiKeyFile` | Ograniczony klucz wirtualny albo ścieżka do pliku sekretu | dostarczyć poza repozytorium |
| `LiteLLM:Model` | Alias podstawowy | `ops-chat` |
| `LiteLLM:FallbackModel` | Alias zapasowy | `reasoning-heavy` |
| `LiteLLM:Fallback:PrimaryAttempts` | Liczba prób aliasu podstawowego | `2` |
| `LiteLLM:Fallback:CooldownSeconds` | Czas pomijania niedostępnego aliasu | `60` |
| `ConnectionStrings:ConnectionString` | PostgreSQL dla XAF EF Core | `EFCoreProvider=Postgres;Host=<host>;...` |
| `MainDemo:PostgresPasswordFile` | Ścieżka do pliku z hasłem PostgreSQL | sekret montowany przez środowisko |
| `AI:Telemetry:OtlpEndpoint` lub `OTEL_EXPORTER_OTLP_ENDPOINT` | Opcjonalny odbiornik OTLP | `http://<odbiornik>:4317` |

Lokalnie ustaw sekrety przez `dotnet user-secrets`; w kontenerze użyj sekretów środowiska lub plików sekretów. Nie przekazuj klucza administracyjnego bramki aplikacji. Nie umieszczaj adresów prywatnych, kluczy ani haseł w `appsettings.json`, kodzie, logach ani diagramach. W PostgreSQL wymagane jest rozszerzenie `citext`; konfiguracja modelu EF Core mapuje tekstowe pola aplikacji do `citext`.

## Przepływ żądania

1. Zalogowany użytkownik otwiera `/ai-assistant` i wysyła wiadomość przez `DxAIChat`.
2. Scoped `IChatClient` zapisuje bezpieczny audyt i tworzy span `MainDemo.AI`; identyfikator użytkownika do bramki jest pseudonimizowany.
3. Guardrails redagują dane wrażliwe na wejściu i wyjściu.
4. `FallbackChatClient` używa aliasu podstawowego, ponawia przejściowe błędy, a po wyczerpaniu prób przełącza się na alias zapasowy z cooldownem.
5. `DataResultBarrierChatClient` ogranicza wynik narzędzia do kontraktu `total`, `shown`, `hasMore` i `nextStep`. `UseDXTools()` udostępnia narzędzia XAF; preflight przechwytuje ich wykonanie.
6. Operacje mutujące wymagają osobnego, jednorazowego zatwierdzenia dla nazwy narzędzia i skrótu argumentów.
7. Ekran pokazuje postęp narzędzi, przycisk przerwania oraz karty rekordów z bezpiecznymi odnośnikami.
8. `AIConversation`, `AIMessage` i `AIToolExecution` zapisują bezpieczne dane przez XAF `IObjectSpace`; w tej aplikacji providerem obiektów jest EF Core/PostgreSQL.
9. OpenTelemetry emituje spany aplikacji, HTTP i narzędzi. Eksport OTLP jest opcjonalny i konfigurowany przez środowisko.

## Komponenty

- **XAF Blazor** — autoryzacja, interfejs czatu, stan rozmowy i operacje narzędziowe.
- **LiteLLM** — bramka modeli zgodna z OpenAI; aliasy oddzielają aplikację od konkretnych modeli i dostawców.
- **Pipeline `IChatClient`** — fallback, adaptery narzędzi DevExpress, bariera danych, guardrails, audyt i tracing.
- **PostgreSQL + EF Core** — dane MainDemo i audyt rozmów. Schema update XAF może zmieniać bazę, dlatego wariant równoległy należy uruchamiać z bazą przeznaczoną dla tego kandydata, bez współdzielenia bazy działającej instancji.
- **OpenTelemetry/OTLP** — obserwowalność bez umieszczania treści rozmów w tagach spanów.

## Zakres i ograniczenia

- Klasyfikacja mutacji opiera się na nazwach narzędzi; nowe nazwy wymagają dopisania do reguł.
- Kontrakt paginacji normalizuje rozpoznane pola JSON, ale nie ustala limitu zapytania w źródłowym narzędziu.
- Audyt redaguje i ogranicza długość treści; awaria zapisu jest logowana i nie zatrzymuje rozmowy.
- Testy kontraktowe nie zastępują ewaluacji jakości odpowiedzi modelu ani testu integracyjnego z bramką.
- Cel wdrożenia tej wersji: PMX2. Publiczna dokumentacja nie zawiera szczegółów adresowych środowiska.
