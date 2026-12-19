import { useEffect, useState } from 'react'
import { fetchMoodSummary } from '../api/adminApi'
import type { DailyMoodSummary } from '../api/types'

export function useMoodSummary(days = 14) {
  const [summary, setSummary] = useState<DailyMoodSummary[]>([])
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    fetchMoodSummary(days).then(setSummary, (e: Error) => setError(e.message))
  }, [days])

  return { summary, error }
}
