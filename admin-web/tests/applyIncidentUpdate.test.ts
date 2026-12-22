import assert from 'node:assert/strict'
import { test } from 'node:test'
import type { Incident, IncidentStatus } from '../src/api/types.ts'
import { applyIncidentUpdate } from '../src/hooks/applyIncidentUpdate.ts'

const incident = (id: number, status: IncidentStatus): Incident => ({
  id,
  employeeId: 'emp-001',
  title: `Incident ${id}`,
  description: 'd',
  severity: 'LOW',
  status,
  createdAt: '2026-01-15T02:00:00Z',
  updatedAt: '2026-01-15T02:00:00Z',
})

test('no filter: the row is replaced in place', () => {
  const list = [incident(1, 'OPEN'), incident(2, 'OPEN')]
  const result = applyIncidentUpdate(list, incident(1, 'RESOLVED'), undefined)
  assert.deepEqual(result.map((i) => [i.id, i.status]), [[1, 'RESOLVED'], [2, 'OPEN']])
})

test('OPEN filter: a row that is no longer OPEN disappears', () => {
  const list = [incident(1, 'OPEN'), incident(2, 'OPEN')]
  const result = applyIncidentUpdate(list, incident(1, 'IN_REVIEW'), 'OPEN')
  assert.deepEqual(result.map((i) => i.id), [2])
})
