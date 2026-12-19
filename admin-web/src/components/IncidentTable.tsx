import type { Incident, IncidentStatus } from '../api/types'
import { INCIDENT_STATUSES } from '../api/types'
import { formatStatus } from '../api/labels'
import { SeverityBadge } from './StatusBadge'

interface Props {
  incidents: Incident[]
  onStatusChange: (id: number, status: IncidentStatus) => void
}

export function IncidentTable({ incidents, onStatusChange }: Props) {
  if (incidents.length === 0) {
    return <p className="p-6 text-center text-sm text-slate-500">No incidents for this filter.</p>
  }
  return (
    <table className="w-full text-left text-sm">
      <thead className="border-b border-slate-200 text-xs uppercase text-slate-500">
        <tr>
          <th className="px-4 py-3">Title</th>
          <th className="px-4 py-3">Employee</th>
          <th className="px-4 py-3">Severity</th>
          <th className="px-4 py-3">Reported</th>
          <th className="px-4 py-3">Status</th>
        </tr>
      </thead>
      <tbody>
        {incidents.map((incident) => (
          <tr key={incident.id} className="border-b border-slate-100 last:border-0">
            <td className="px-4 py-3">
              <div className="font-medium text-slate-900">{incident.title}</div>
              <div className="text-slate-500">{incident.description}</div>
            </td>
            <td className="px-4 py-3 text-slate-700">{incident.employeeId}</td>
            <td className="px-4 py-3">
              <SeverityBadge severity={incident.severity} />
            </td>
            <td className="px-4 py-3 text-slate-600">{new Date(incident.createdAt).toLocaleString()}</td>
            <td className="px-4 py-3">
              {/* A resolved incident is closed (backend rule), so the select is disabled. */}
              <select
                aria-label={`Status of ${incident.title}`}
                className="rounded border border-slate-300 bg-white px-2 py-1 disabled:bg-slate-50 disabled:text-slate-400"
                value={incident.status}
                disabled={incident.status === 'RESOLVED'}
                onChange={(e) => onStatusChange(incident.id, e.target.value as IncidentStatus)}
              >
                {INCIDENT_STATUSES.map((s) => (
                  <option key={s} value={s}>
                    {formatStatus(s)}
                  </option>
                ))}
              </select>
            </td>
          </tr>
        ))}
      </tbody>
    </table>
  )
}
