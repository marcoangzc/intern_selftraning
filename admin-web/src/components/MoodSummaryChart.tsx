import type { DailyMoodSummary } from '../api/types'

/** Simple bar chart drawn with Tailwind divs: bar height = average mood (1..5). */
export function MoodSummaryChart({ summary }: { summary: DailyMoodSummary[] }) {
  if (summary.length === 0) {
    return <p className="text-sm text-slate-500">No check-ins in this period.</p>
  }
  return (
    <div className="flex h-40 items-end gap-2">
      {summary.map((day) => (
        <div key={day.date} className="flex h-full flex-1 flex-col items-center gap-1">
          <span className="text-xs text-slate-600">{day.averageMood.toFixed(1)}</span>
          {/* flex-1 gives this box a real height, so the bar can use a % of it */}
          <div className="flex w-full flex-1 items-end">
            <div
              className="w-full rounded-t bg-emerald-600"
              style={{ height: `${(day.averageMood / 5) * 100}%` }}
              title={`${day.checkInCount} check-ins`}
            />
          </div>
          <span className="text-[10px] text-slate-500">{day.date.slice(5)}</span>
        </div>
      ))}
    </div>
  )
}
