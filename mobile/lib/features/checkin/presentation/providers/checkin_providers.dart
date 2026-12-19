import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/checkin_repository.dart';
import '../../data/models/mood_check_in.dart';

/// Last 30 days of the user's check-ins, newest first.
/// Used by both HistoryPage and TrendsPage, so the API is called once and shared.
/// `ref.invalidate(moodHistoryProvider)` forces a reload.
final moodHistoryProvider = FutureProvider.autoDispose<List<MoodCheckIn>>((ref) {
  return ref.watch(checkInRepositoryProvider).getHistory(days: 30);
});

/// Handles the "submit check-in" action.
/// state = AsyncData(null) idle/done, AsyncLoading while sending, AsyncError on failure.
class SubmitCheckInController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  /// Returns true on success so the page can show a message.
  Future<bool> submit({required int mood, String? note}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(checkInRepositoryProvider).submitCheckIn(mood: mood, note: note),
    );
    if (!state.hasError) {
      // the history changed on the server -> refetch it next time it is watched
      ref.invalidate(moodHistoryProvider);
    }
    return !state.hasError;
  }
}

final submitCheckInControllerProvider =
    AsyncNotifierProvider<SubmitCheckInController, void>(SubmitCheckInController.new);
