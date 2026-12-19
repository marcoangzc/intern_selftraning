import { request } from './client'
import type { DailyMoodSummary, Incident, IncidentStatus } from './types'

// One function per admin endpoint (IncidentController.java, MoodCheckInController.java).

export function fetchIncidents(status?: IncidentStatus): Promise<Incident[]> {
  const query = status ? `?status=${status}` : ''
  return request<Incident[]>(`/api/v1/admin/incidents${query}`)
}

export function updateIncidentStatus(id: number, status: IncidentStatus): Promise<Incident> {
  return request<Incident>(`/api/v1/admin/incidents/${id}/status`, {
    method: 'PATCH',
    body: JSON.stringify({ status }),
  })
}

export function fetchMoodSummary(days = 14): Promise<DailyMoodSummary[]> {
  return request<DailyMoodSummary[]>(`/api/v1/admin/checkins/summary?days=${days}`)
}
