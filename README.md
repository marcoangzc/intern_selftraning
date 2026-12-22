# Wellness Platform — Intern Self-Training

A small practice project that copies the shape of an enterprise employee-wellness product:
employees check in their mood and report workplace incidents from a mobile app, and admins
review everything in a web dashboard.

| Folder | What | Stack |
|---|---|---|
| [`backend/`](backend/README.md) | REST API for check-ins and incident reports | Java 21, Spring Boot 4, Spring Data JPA, Flyway, H2 / PostgreSQL |
| [`mobile/`](mobile/README.md) | Employee app | Flutter, Riverpod, Freezed, AutoRoute, Dio, fl_chart |
| [`admin-web/`](admin-web/README.md) | Admin dashboard | React 19, TypeScript, Tailwind CSS 4, Vite |

## How the three projects connect

```mermaid
flowchart LR
    subgraph Mobile["mobile/ (Flutter)"]
        P[Page widget] --> PR[Riverpod provider]
        PR --> R[Repository]
        R --> S[ApiService + Dio]
    end
    subgraph Web["admin-web/ (React)"]
        C[Component] --> H[hook]
        H --> A[adminApi.ts + fetch]
    end
    subgraph Backend["backend/ (Spring Boot)"]
        CT[Controller] --> SV[Service]
        SV --> RP[Repository]
        RP --> E[Entity]
    end
    DB[(H2 or PostgreSQL<br/>schema by Flyway)]

    S -- "HTTP JSON<br/>X-Employee-Id header" --> CT
    A -- "HTTP JSON<br/>/api/v1/admin/*" --> CT
    E --> DB
```

### One request end to end: "Submit check-in"

```mermaid
sequenceDiagram
    actor U as Employee
    participant Page as CheckInPage
    participant Ctrl as SubmitCheckInController (Riverpod)
    participant Repo as CheckInRepository
    participant Api as CheckInApiService (Dio)
    participant C as MoodCheckInController.java
    participant S as MoodCheckInService.java
    participant R as MoodCheckInRepository.java
    participant DB as mood_check_in table

    U->>Page: tap mood + "Submit check-in"
    Page->>Ctrl: submit(mood, note)
    Ctrl->>Repo: submitCheckIn(mood, note)
    Repo->>Api: submit(CreateMoodCheckInRequest)
    Api->>C: POST /api/v1/checkins {mood, note}
    C->>C: @Valid checks mood 1..5
    C->>S: submit(employeeId, request)
    S->>R: existsByEmployeeIdAndCheckInDate()
    R->>DB: SELECT
    S->>R: save(new MoodCheckIn)
    R->>DB: INSERT
    S-->>C: MoodCheckInResponse
    C-->>Api: 201 Created + JSON
    Api-->>Repo: MoodCheckIn (Freezed)
    Repo-->>Ctrl: MoodCheckIn
    Ctrl->>Ctrl: ref.invalidate(moodHistoryProvider)
    Ctrl-->>Page: state = AsyncData
    Page-->>U: SnackBar "Check-in saved"
```

If the employee already checked in today, `MoodCheckInService` throws `BusinessRuleException`,
`GlobalExceptionHandler` turns it into `409 {"message": "..."}`, the repository turns the
`DioException` into `ApiException`, and the page shows the message in red.

## Run everything locally

Prerequisites: JDK 21+, Flutter SDK, Node.js 20+. No database install needed (H2 in memory).

```powershell
# 1. API on http://localhost:8080
cd backend
.\mvnw.cmd spring-boot:run
```

```powershell
# 2. Admin dashboard on http://localhost:5173
cd admin-web
npm install
npm run dev
```

```powershell
# 3. Mobile app (Chrome, Windows desktop, or an Android emulator)
cd mobile
flutter pub get
flutter run -d chrome
```

Log in with any ID like `emp-001` and any password (fake auth).

Run all tests:

```powershell
cd backend; .\mvnw.cmd test; cd ..\mobile; flutter test; cd ..\admin-web; npm test; npm run build
```

## API at a glance

| Method | Path | Who | What |
|---|---|---|---|
| POST | `/api/v1/checkins` | employee | submit today's mood (1–5) + optional note |
| GET | `/api/v1/checkins/me?days=30` | employee | my check-in history, newest first |
| POST | `/api/v1/incidents` | employee | report an incident |
| GET | `/api/v1/incidents/me` | employee | my incident reports |
| GET | `/api/v1/admin/incidents?status=OPEN` | admin | all incident reports |
| PATCH | `/api/v1/admin/incidents/{id}/status` | admin | change status (resolved cannot be re-opened) |
| GET | `/api/v1/admin/checkins/summary?days=14` | admin | average mood per day |

Employee endpoints read the caller from the `X-Employee-Id` header (stand-in for a real JWT).

## Git history

Every feature was built on its own branch and merged with `--no-ff`, so `git log --graph`
shows each feature as a bubble:

```
git log --oneline --graph
```

| Branch | Content |
|---|---|
| `feature/backend-mood-checkin` | check-in API, Flyway V1/V2, exception handling, tests |
| `feature/backend-incident-report` | incident API, Flyway V3, service + repository tests |
| `feature/mobile-app` | Flutter app: core/auth → check-in → incidents + routing |
| `feature/admin-web` | React admin dashboard |
| `docs/readme-architecture` | these READMEs and diagrams |

Commit messages follow [Conventional Commits](https://www.conventionalcommits.org/):
`feat(scope): ...`, `fix(scope): ...`, `docs: ...`, `chore: ...`.
