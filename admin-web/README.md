# admin-web — Wellness Admin (React)

Admin dashboard: all incident reports (filter by status, change status) and a 14-day average
mood chart. React 19 · TypeScript · Tailwind CSS 4 · Vite.

## Run

Start the backend first (`backend/`, port 8080).

```powershell
npm install
npm run dev        # http://localhost:5173
npm run build      # type-check (tsc) + production build
npm run lint       # oxlint
npm test           # unit tests, Node's built-in runner (Node 22.18+)
```

In dev, Vite forwards every `/api/...` request to `http://localhost:8080` (see `vite.config.ts`),
so the browser sees one origin and CORS is not involved.

## Architecture

```mermaid
flowchart TB
    App["App.tsx<br/>page layout, filter state"] --> Hooks
    App --> Comp["components/<br/>IncidentTable, MoodSummaryChart, StatusBadge"]
    Hooks["hooks/<br/>useIncidents, useMoodSummary<br/>data + loading + error + actions"] --> AdminApi
    AdminApi["api/adminApi.ts<br/>one function per endpoint"] --> Client
    Client["api/client.ts<br/>fetch wrapper → ApiError"] --> API[(Spring Boot /api/v1/admin)]
    Types["api/types.ts<br/>mirrors backend DTOs"] -.-> AdminApi
```

The layering matches the Flutter app: component ≈ page, hook ≈ Riverpod provider,
`adminApi.ts` ≈ ApiService, `types.ts` ≈ Freezed models.

## Folder structure

```
src/
├── main.tsx                     React entry
├── App.tsx                      dashboard page
├── index.css                    @import "tailwindcss"
├── api/
│   ├── types.ts                 Incident, DailyMoodSummary, ApiErrorBody
│   ├── client.ts                request<T>() + ApiError
│   ├── adminApi.ts              fetchIncidents, updateIncidentStatus, fetchMoodSummary
│   └── labels.ts                display text for statuses
├── hooks/
│   ├── useIncidents.ts
│   ├── applyIncidentUpdate.ts   pure list update, tested in tests/
│   └── useMoodSummary.ts
└── components/
    ├── IncidentTable.tsx
    ├── MoodSummaryChart.tsx     bar chart with plain Tailwind divs
    └── StatusBadge.tsx
```
