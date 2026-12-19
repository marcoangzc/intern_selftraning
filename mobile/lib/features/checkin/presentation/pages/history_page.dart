import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../providers/checkin_providers.dart';
import '../widgets/mood_selector.dart';

/// Tab 2: list of past check-ins.
@RoutePage()
class HistoryPage extends ConsumerWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final history = ref.watch(moodHistoryProvider);
    final dateFormat = DateFormat('EEE, d MMM yyyy');

    // AsyncValue has 3 states; `when` forces us to handle all of them.
    return history.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, _) => _ErrorView(
        message: error.toString(),
        onRetry: () => ref.invalidate(moodHistoryProvider),
      ),
      data: (items) {
        if (items.isEmpty) {
          return const Center(child: Text('No check-ins yet. Start with today!'));
        }
        return RefreshIndicator(
          onRefresh: () => ref.refresh(moodHistoryProvider.future),
          child: ListView.separated(
            itemCount: items.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final item = items[i];
              return ListTile(
                leading: Text(moodEmoji[item.mood]!, style: const TextStyle(fontSize: 28)),
                title: Text(dateFormat.format(item.checkInDate)),
                subtitle: Text(item.note ?? moodLabel[item.mood]!),
              );
            },
          ),
        );
      },
    );
  }
}

class _ErrorView extends StatelessWidget {
  const _ErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 12),
            OutlinedButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
