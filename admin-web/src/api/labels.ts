import type { IncidentStatus } from './types'

const statusLabel: Record<IncidentStatus, string> = {
  OPEN: 'Open',
  IN_REVIEW: 'In review',
  RESOLVED: 'Resolved',
}

export function formatStatus(status: IncidentStatus) {
  return statusLabel[status]
}
