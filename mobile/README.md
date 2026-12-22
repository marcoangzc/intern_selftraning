# mobile — Wellness app (Flutter)

Employee app: fake login, daily mood check-in, history list, trend chart, incident reports.
Flutter 3.50 · Riverpod 3 · Freezed 4 · json_serializable · AutoRoute 11 · Dio · fl_chart.

## Run

Start the backend first (`backend/`, port 8080).

```powershell
flutter pub get
flutter run -d chrome            # or: -d windows, or an Android emulator
flutter test                     # 10 tests
flutter analyze
```

The API address comes from `lib/core/config/app_config.dart`:
`localhost:8080` by default, `10.0.2.2:8080` on the Android emulator. Override it:

```powershell
flutter run -d chrome --dart-define=API_BASE_URL=http://192.168.1.20:8080
```

Login: any ID like `emp-001`, any non-empty password.

### Code generation

Files ending in `.freezed.dart`, `.g.dart` and `app_router.gr.dart` are generated. They are
committed so the app runs right after cloning, but after you change a `@freezed` model or a
`@RoutePage()` page you must regenerate them:

```powershell
dart run build_runner build      # once
dart run build_runner watch      # keep regenerating while you code
```

## Architecture

```mermaid
flowchart TB
    subgraph presentation
        Page["Page (ConsumerWidget)<br/>CheckInPage / HistoryPage / TrendsPage"]
        Prov["Riverpod providers<br/>moodHistoryProvider<br/>submitCheckInControllerProvider"]
    end
    subgraph data
        Repo["Repository<br/>CheckInRepository<br/>DioException → ApiException"]
        Svc["ApiService<br/>CheckInApiService<br/>one method per endpoint"]
        Model["Freezed models<br/>MoodCheckIn, CreateMoodCheckInRequest"]
    end
    Dio["dioProvider<br/>base URL + X-Employee-Id interceptor"]
    API[(Spring Boot API)]

    Page -- "ref.watch / ref.read" --> Prov
    Prov --> Repo
    Repo --> Svc
    Svc --> Dio --> API
    Svc -. "fromJson / toJson" .-> Model
```

- **Page** only draws UI and calls provider methods. It never uses Dio.
- **Provider** holds state (`AsyncValue`: loading / data / error) and actions.
- **Repository** is the API the UI layer sees; it hides HTTP and turns errors into `ApiException`.
- **ApiService** is raw HTTP: build the request, parse JSON into a Freezed model.
- Every layer gets the next one through a provider (`ref.watch(checkInRepositoryProvider)`), so
  tests can swap any of them with `overrideWithValue` (see `test/features/checkin/`).

### Routing (AutoRoute)

```mermaid
flowchart LR
    Login["/login<br/>LoginPage"] -->|replaceAll| Home
    subgraph Home["/ HomePage (AuthGuard, bottom tabs)"]
        T1["check-in<br/>CheckInPage"]
        T2["history<br/>HistoryPage"]
        T3["trends<br/>TrendsPage"]
    end
    Home -->|push| Inc["/incidents<br/>IncidentPage (AuthGuard)"]
```

`AuthGuard` (`lib/app/router/auth_guard.dart`) sends logged-out users to `LoginRoute`.

## Folder structure

```
lib/
├── main.dart                         ProviderScope + app
├── app/
│   ├── app.dart                      MaterialApp.router + theme
│   └── router/
│       ├── app_router.dart           route table + appRouterProvider
│       ├── app_router.gr.dart        (generated) LoginRoute, HomeRoute, ...
│       └── auth_guard.dart
├── core/
│   ├── config/app_config.dart        API base URL
│   └── network/
│       ├── dio_provider.dart         shared Dio client + interceptor
│       └── api_exception.dart        backend ApiError → Dart exception
└── features/
    ├── auth/        data/auth_repository.dart · domain/session.dart · presentation/{auth_controller, login_page}.dart
    ├── home/        home_page.dart (tab shell)
    ├── checkin/
    │   ├── data/              models/ · checkin_api_service.dart · checkin_repository.dart
    │   └── presentation/      providers/ · pages/ · widgets/ (mood_selector, mood_chart)
    └── incident/
        ├── data/              models/incident.dart · incident_api_service.dart · incident_repository.dart
        └── presentation/      providers/incident_providers.dart · pages/incident_page.dart
test/
├── core/api_exception_test.dart                 error mapping + enum JSON
├── features/checkin/checkin_pages_test.dart     widget tests with a mocked repository
└── features/incident/incident_page_test.dart    leaving mid-send, reload after a failed load
```
