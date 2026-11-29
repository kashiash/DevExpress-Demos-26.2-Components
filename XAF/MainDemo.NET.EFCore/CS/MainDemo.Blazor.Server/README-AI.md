# Asystent AI w MainDemo EF Core

Ten projekt uruchamia asystenta AI MainDemo przez bramkę modeli zgodną z OpenAI. Kod aplikacji nie zawiera adresu bramki ani poświadczeń; lokalnie podaj je przez User Secrets, a przy wdrożeniu przez sekrety środowiska.

## Architektura i przepływ

![Animowany przepływ AI przez routing bramki, ochronę danych, model, narzędzia XAF i telemetrię](../../../../docs/ai/assets/ai-flow.gif)

Zobacz [pełny animowany diagram](../../../../docs/ai/ai-flow.html) oraz [przewodnik po architekturze i konfiguracji](../../../../docs/ai/README.md).

Przepływ żądania: `DxAIChat → scoped IChatClient → guardrails i preflight narzędzi → bramka modeli`. Pipeline obsługuje podstawowy i zapasowy alias modelu, redaguje dane wrażliwe, wymaga jednorazowego potwierdzenia mutacji, normalizuje paginację wyników narzędzi i zapisuje bezpieczny audyt rozmów przez XAF ObjectSpace z providerem EF Core. Ślady OpenTelemetry są eksportowane tylko po skonfigurowaniu odbiornika OTLP.

## Ustawienia

- `LiteLLM:BaseUrl` — bazowy adres API zgodnego z OpenAI.
- `LiteLLM:ApiKey` lub `LiteLLM:ApiKeyFile` — ograniczony klucz wirtualny albo ścieżka do zamontowanego pliku sekretu.
- `LiteLLM:Model` i `LiteLLM:FallbackModel` — aliasy funkcjonalne; domyślnie `ops-chat` i `reasoning-heavy`.
- `LiteLLM:Fallback:PrimaryAttempts` i `LiteLLM:Fallback:CooldownSeconds` — polityka ponowień i cooldownu.
- `ConnectionStrings:ConnectionString` — connection string PostgreSQL z prefiksem `EFCoreProvider=Postgres` albo `EFCoreProvider=PostgreSql`.
- `MainDemo:PostgresPasswordFile` — opcjonalna ścieżka do zamontowanego pliku z hasłem bazy.
- `AI:Telemetry:OtlpEndpoint` lub `OTEL_EXPORTER_OTLP_ENDPOINT` — opcjonalny odbiornik OTLP.

Przed aktualizacją schematu XAF włącz rozszerzenie PostgreSQL `citext`. Sekretów, prywatnych adresów ani identyfikatorów środowiska nie zapisuj w repozytorium. Równoległe wdrożenie powinno używać bazy przeznaczonej dla kandydata, ponieważ aktualizacja schematu XAF zmienia stan bazy.

## Lokalna weryfikacja

Kompilacja: `dotnet build MainDemo.Blazor.Server/MainDemo.Blazor.Server.csproj -c Release`. Test czatu w przeglądarce wymaga skonfigurowanych sekretów bramki i bazy testowej.
