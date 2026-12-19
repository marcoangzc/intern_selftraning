import type { ApiErrorBody } from './types'

/** Thrown for any non-2xx response, carrying the backend's message. */
export class ApiError extends Error {
  readonly status: number
  constructor(status: number, message: string) {
    super(message)
    this.status = status
  }
}

/**
 * Small fetch wrapper: JSON in, JSON out, errors turned into ApiError.
 * Paths are relative ("/api/v1/..."); the Vite proxy sends them to Spring Boot.
 */
export async function request<T>(path: string, init?: RequestInit): Promise<T> {
  let response: Response
  try {
    response = await fetch(path, {
      ...init,
      headers: { 'Content-Type': 'application/json', ...init?.headers },
    })
  } catch {
    throw new ApiError(0, 'Cannot reach the server. Is the backend running?')
  }
  if (!response.ok) {
    const body = (await response.json().catch(() => null)) as ApiErrorBody | null
    throw new ApiError(response.status, body?.message ?? `Request failed (${response.status})`)
  }
  return (await response.json()) as T
}
