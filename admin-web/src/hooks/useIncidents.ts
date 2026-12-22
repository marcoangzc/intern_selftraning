import { useCallback, useEffect, useState } from 'react'
import { fetchIncidents, updateIncidentStatus } from '../api/adminApi'
import type { Incident, IncidentStatus } from '../api/types'
import { applyIncidentUpdate } from './applyIncidentUpdate'

/** The last finished load, remembering which filter it was for. */
interface LoadResult {
  filter: IncidentStatus | undefined
  incidents: Incident[]
  error: string | null
}

/**
 * Loads incidents for the selected filter and exposes a changeStatus action.
 * Same idea as a Riverpod AsyncNotifier in the Flutter app: data + loading + error + actions.
 */
export function useIncidents(filter: IncidentStatus | undefined) {
  const [result, setResult] = useState<LoadResult | null>(null)

  useEffect(() => {
    let cancelled = false // ignore a slow old response if the filter changed meanwhile
    fetchIncidents(filter).then(
      (incidents) => !cancelled && setResult({ filter, incidents, error: null }),
      (e: Error) => !cancelled && setResult({ filter, incidents: [], error: e.message }),
    )
    return () => {
      cancelled = true
    }
  }, [filter])

  // "loading" is derived, not stored: we are loading until a result for THIS filter arrives.
  const loading = result === null || result.filter !== filter

  /** Returns an error message, or null on success. */
  const changeStatus = useCallback(async (id: number, status: IncidentStatus) => {
    try {
      const updated = await updateIncidentStatus(id, status)
      // r.filter = the filter this list was loaded with, even if the user switched meanwhile
      setResult((r) => r && { ...r, incidents: applyIncidentUpdate(r.incidents, updated, r.filter) })
      return null
    } catch (e) {
      return (e as Error).message
    }
  }, [])

  return { incidents: result?.incidents ?? [], loading, error: result?.error ?? null, changeStatus }
}
