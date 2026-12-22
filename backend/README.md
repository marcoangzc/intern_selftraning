# backend — Wellness API (Spring Boot)

REST API for mood check-ins and incident reports.
Java 21 · Spring Boot 4.2 · Spring Data JPA · Bean Validation · Flyway · H2 / PostgreSQL · JUnit 5 + Mockito.

## Run

```powershell
.\mvnw.cmd spring-boot:run        # http://localhost:8080, in-memory H2
.\mvnw.cmd test                   # 24 tests
```

Maven is downloaded by the wrapper (`mvnw`), no install needed.

- H2 console: http://localhost:8080/h2-console — JDBC URL `jdbc:h2:mem:wellness`, user `sa`, empty password.
- Data is reset on every restart (in-memory). Flyway re-creates the tables and the demo rows.

### With PostgreSQL (like production)

```powershell
docker compose up -d
.\mvnw.cmd spring-boot:run "-Dspring-boot.run.profiles=postgres"
```

Open the same database in DBeaver: host `localhost`, port `5432`, database/user/password `wellness`.

### Try it with curl

```powershell
curl.exe -X POST localhost:8080/api/v1/checkins -H "Content-Type: application/json" -H "X-Employee-Id: emp-001" -d '{\"mood\":4,\"note\":\"ok\"}'
curl.exe localhost:8080/api/v1/checkins/me -H "X-Employee-Id: emp-001"
curl.exe localhost:8080/api/v1/admin/incidents
```

## Layers

```mermaid
flowchart TB
    HTTP([HTTP request JSON]) --> Controller
    Controller["Controller<br/>URL + HTTP status + @Valid<br/><i>MoodCheckInController</i>"] -->|request DTO| Service
    Service["Service<br/>business rules + @Transactional<br/><i>MoodCheckInService</i>"] -->|entity| Repository
    Repository["Repository<br/>Spring Data JPA interface<br/><i>MoodCheckInRepository</i>"] --> Entity
    Entity["Entity<br/>one row of a table<br/><i>MoodCheckIn</i>"] --> DB[(mood_check_in)]
    Service -->|response DTO| Controller
    Service -. throws .-> Handler["GlobalExceptionHandler<br/>exception → ApiError JSON"]
    Flyway["Flyway<br/>db/migration/V*.sql"] -. creates tables .-> DB
```

| Layer | Does | Does NOT |
|---|---|---|
| Controller | map URL/method, read header/body, `@Valid`, pick HTTP status | contain rules or touch the DB |
| Service | business rules (one check-in per day, resolved can't re-open), transactions | know about HTTP |
| Repository | queries (derived from method names or `@Query` JPQL) | contain rules |
| Entity | map Java fields ↔ table columns | get sent to clients |
| DTO | the JSON shape in (`Create...Request`) and out (`...Response`) | carry JPA annotations |

## Folder structure

```
backend/
├── pom.xml                         dependencies (Spring Boot starters, Flyway, H2, PostgreSQL)
├── docker-compose.yml              local PostgreSQL for the "postgres" profile
└── src/
    ├── main/java/com/fermion/wellness/
    │   ├── WellnessApiApplication.java      entry point (main)
    │   ├── common/
    │   │   ├── config/AppConfig.java        Clock bean (testable "today")
    │   │   ├── config/WebConfig.java        CORS for browser clients
    │   │   ├── validation/ValidEmployeeId   constraint for the X-Employee-Id header
    │   │   └── exception/                   ApiError, GlobalExceptionHandler, custom exceptions
    │   ├── checkin/                         feature: mood check-ins
    │   │   ├── controller/  service/  repository/  entity/  dto/
    │   └── incident/                        feature: incident reports
    │       ├── controller/  service/  repository/  entity/  dto/
    ├── main/resources/
    │   ├── application.yml                  default config (H2)
    │   ├── application-postgres.yml         PostgreSQL profile
    │   └── db/migration/                    Flyway: V1, V2 (seed), V3, V4 (version column)
    └── test/java/com/fermion/wellness/
        ├── checkin/MoodCheckInServiceTest.java      unit test, Mockito, fixed Clock
        ├── checkin/MoodCheckInControllerTest.java   @WebMvcTest: status codes + validation
        ├── checkin/MoodCheckInConcurrencyTest.java  double submit at the same moment
        ├── common/ApiErrorShapeTest.java            every error returns ApiError JSON
        ├── incident/IncidentServiceTest.java        unit test
        └── incident/IncidentReportRepositoryTest.java  @DataJpaTest on H2 + Flyway
```

Code is grouped **by feature first** (`checkin/`, `incident/`), then by layer. Adding a feature
means adding one new folder, not touching five shared ones.

## Flyway rules

- Files are named `V<number>__<description>.sql` and run once, in order. Flyway records them in
  the `flyway_schema_history` table.
- Never edit a migration that already ran somewhere. To change the schema, add `V5__...sql`.
- `spring.jpa.hibernate.ddl-auto=validate`: Hibernate does not create tables, it only checks
  that the entities match what Flyway built. A mismatch stops the app at startup.

## Not included (on purpose)

- Real authentication (JWT / Spring Security). The `X-Employee-Id` header stands in for it.
- gRPC. The same service classes could be exposed through a gRPC endpoint next to the REST
  controllers; only the controller layer would change.
