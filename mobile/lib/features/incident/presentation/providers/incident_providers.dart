import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/incident_repository.dart';
import '../../data/models/incident.dart';

/// "My incident reports" list. Exposed as an AsyncNotifier (not a FutureProvider)
/// because it also has an action, [report], that updates the same list.
class MyIncidentsController extends AsyncNotifier<List<Incident>> {
  @override
  Future<List<Incident>> build() => ref.watch(incidentRepositoryProvider).getMine();

  /// Sends the report, then puts it at the top of the current list (no refetch needed).
  /// Throws ApiException so the form can show the message.
  Future<void> report({required String title, required String description, required Severity severity}) async {
    final created = await ref
        .read(incidentRepositoryProvider)
        .report(title: title, description: description, severity: severity);
    state = AsyncData([created, ...state.value ?? []]);
  }
}

final myIncidentsProvider =
    AsyncNotifierProvider.autoDispose<MyIncidentsController, List<Incident>>(MyIncidentsController.new);
