// TypeScript mirrors of the backend DTOs (see backend/.../dto/*.java).

export type Severity = 'LOW' | 'MEDIUM' | 'HIGH'
export type IncidentStatus = 'OPEN' | 'IN_REVIEW' | 'RESOLVED'

export const INCIDENT_STATUSES: IncidentStatus[] = ['OPEN', 'IN_REVIEW', 'RESOLVED']

/** IncidentResponse.java */
export interface Incident {
  id: number
  employeeId: string
  title: string
  description: string
  severity: Severity
  status: IncidentStatus
  createdAt: string // ISO-8601
  updatedAt: string
}

/** DailyMoodSummary.java */
export interface DailyMoodSummary {
  date: string // yyyy-MM-dd
  averageMood: number
  checkInCount: number
}

/** ApiError.java – the error body every endpoint returns */
export interface ApiErrorBody {
  status: number
  error: string
  message: string
  fieldErrors: Record<string, string>
}
