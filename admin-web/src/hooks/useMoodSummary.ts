import { useEffect, useState } from 'react'
import { fetchMoodSummary } from '../api/adminApi'
import type { DailyMoodSummary } from '../api/types'

/** The last finished load, remembering which period it was for (same pattern as useIncidents). */
interface LoadResult {
  days: number
  summary: DailyMoodSummary[]
  error: string | null
}

export function useMoodSummary(days = 14) {
  const [result, setResult] = useState<LoadResult | null>(null)

  useEffect(() => {
    let cancelled = false
    fetchMoodSummary(days).then(
      (summary) => !cancelled && setResult({ days, summary, error: null }),
      (e: Error) => !cancelled && setResult({ days, summary: [], error: e.message }),
    )
    return () => {
      cancelled = true
    }
  }, [days])

  const loading = result === null || result.days !== days

  return { summary: result?.summary ?? [], loading, error: result?.error ?? null }
}
