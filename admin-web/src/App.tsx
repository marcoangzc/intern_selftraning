import { useState } from 'react'
import type { IncidentStatus } from './api/types'
import { INCIDENT_STATUSES } from './api/types'
import { IncidentTable } from './components/IncidentTable'
import { MoodSummaryChart } from './components/MoodSummaryChart'
import { formatStatus } from './api/labels'
import { useIncidents } from './hooks/useIncidents'
import { useMoodSummary } from './hooks/useMoodSummary'

export default function App() {
  const [filter, setFilter] = useState<IncidentStatus | undefined>(undefined)
  const [actionError, setActionError] = useState<string | null>(null)
  const { incidents, loading, error, changeStatus } = useIncidents(filter)
  const { summary, loading: summaryLoading, error: summaryError } = useMoodSummary(14)

  const handleStatusChange = async (id: number, status: IncidentStatus) => {
    setActionError(await changeStatus(id, status))
  }

  const handleFilterChange = (status: IncidentStatus | undefined) => {
    setActionError(null) // an old error does not belong to the new list
    setFilter(status)
  }

  const openCount = incidents.filter((i) => i.status === 'OPEN').length

  return (
    <div className="min-h-screen bg-slate-50">
      <header className="border-b border-slate-200 bg-white">
        <div className="mx-auto max-w-6xl px-6 py-4">
          <h1 className="text-xl font-semibold text-slate-900">Wellness Admin</h1>
          <p className="text-sm text-slate-500">Incident reports and team mood</p>
        </div>
      </header>

      <main className="mx-auto grid max-w-6xl gap-6 px-6 py-6">
        <section className="rounded-lg border border-slate-200 bg-white p-5">
          <h2 className="mb-4 font-medium text-slate-900">Average mood, last 14 days</h2>
          {summaryLoading ? (
            <p className="text-sm text-slate-500">Loading…</p>
          ) : summaryError ? (
            <p className="text-sm text-red-600">{summaryError}</p>
          ) : (
            <MoodSummaryChart summary={summary} />
          )}
        </section>

        <section className="rounded-lg border border-slate-200 bg-white">
          <div className="flex flex-wrap items-center justify-between gap-3 border-b border-slate-200 px-4 py-3">
            <h2 className="font-medium text-slate-900">
              Incident reports {filter === undefined && <span className="text-slate-500">· {openCount} open</span>}
            </h2>
            <div className="flex gap-1" role="group" aria-label="Filter by status">
              {[undefined, ...INCIDENT_STATUSES].map((s) => (
                <button
                  key={s ?? 'ALL'}
                  aria-pressed={filter === s}
                  onClick={() => handleFilterChange(s)}
                  className={`rounded px-3 py-1 text-sm ${
                    filter === s ? 'bg-emerald-600 text-white' : 'text-slate-600 hover:bg-slate-100'
                  }`}
                >
                  {s ? formatStatus(s) : 'All'}
                </button>
              ))}
            </div>
          </div>
          {actionError && <p role="alert" className="px-4 pt-3 text-sm text-red-600">{actionError}</p>}
          {loading ? (
            <p className="p-6 text-center text-sm text-slate-500">Loading…</p>
          ) : error ? (
            <p className="p-6 text-center text-sm text-red-600">{error}</p>
          ) : (
            <IncidentTable incidents={incidents} onStatusChange={handleStatusChange} />
          )}
        </section>
      </main>
    </div>
  )
}
