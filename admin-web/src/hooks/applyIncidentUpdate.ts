import type { Incident, IncidentStatus } from '../api/types.ts'

/**
 * Puts an updated incident back into the list. If a status filter is active and the incident
 * no longer matches it, the row is removed. Pure function, so it is easy to test without React.
 */
export function applyIncidentUpdate(
  incidents: Incident[],
  updated: Incident,
  filter: IncidentStatus | undefined,
): Incident[] {
  if (filter !== undefined && updated.status !== filter) {
    return incidents.filter((i) => i.id !== updated.id)
  }
  return incidents.map((i) => (i.id === updated.id ? updated : i))
}
