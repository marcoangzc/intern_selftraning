import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../providers/checkin_providers.dart';
import '../widgets/mood_chart.dart';

/// Tab 3: mood chart + average. Reuses [moodHistoryProvider] (no extra API call).
@RoutePage()
class TrendsPage extends ConsumerWidget {
  const TrendsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(moodHistoryProvider);

    return history.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => Center(child: Text(error.toString())),
      data: (items) {
        if (items.length < 2) {
          return const Center(child: Text('Check in on at least 2 days to see a trend.'));
        }
        final average = items.map((e) => e.mood).reduce((a, b) => a + b) / items.length;
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Last 30 days', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              Text('Average mood: ${average.toStringAsFixed(1)} / 5 · ${items.length} check-ins'),
              const SizedBox(height: 24),
              SizedBox(height: 260, child: MoodChart(checkIns: items)),
            ],
          ),
        );
      },
    );
  }
}
