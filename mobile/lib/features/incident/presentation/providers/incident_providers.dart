import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/incident_repository.dart';
import '../../data/models/incident.dart';

/// "My incident reports" list. Exposed as an AsyncNotifier (not a FutureProvider)
/// because it also has an action, [report], that updates the same list.
class MyIncidentsController extends AsyncNotifier<List<Incident>> {
  @override
  Future<List<Incident>> build() => ref.watch(incidentRepositoryProvider).getMine();

  /// Sends the report, then puts it at the top of the current list (no refetch needed).
  /// If the list never loaded there is nothing to add to, so it is fetched again instead.
  /// Throws ApiException so the form can show the message.
  Future<void> report({required String title, required String description, required Severity severity}) async {
    final created = await ref
        .read(incidentRepositoryProvider)
        .report(title: title, description: description, severity: severity);
    if (!ref.mounted) return; // the page was closed while we were waiting
    final current = state.value;
    if (current == null) {
      ref.invalidateSelf();
    } else {
      state = AsyncData([created, ...current]);
    }
  }
}

final myIncidentsProvider =
    AsyncNotifierProvider.autoDispose<MyIncidentsController, List<Incident>>(MyIncidentsController.new);
