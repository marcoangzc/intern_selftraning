import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wellness_app/core/network/api_exception.dart';
import 'package:wellness_app/features/incident/data/incident_repository.dart';
import 'package:wellness_app/features/incident/data/models/incident.dart';
import 'package:wellness_app/features/incident/presentation/pages/incident_page.dart';

class MockIncidentRepository extends Mock implements IncidentRepository {}

Incident incident(int id, String title) => Incident(
      id: id,
      employeeId: 'emp-001',
      title: title,
      description: 'd',
      severity: Severity.low,
      status: IncidentStatus.open,
      createdAt: DateTime.utc(2026, 1, 15),
      updatedAt: DateTime.utc(2026, 1, 15),
    );

Widget wrap(Widget page, IncidentRepository repo) => ProviderScope(
      overrides: [incidentRepositoryProvider.overrideWithValue(repo)],
      // retry off: Riverpod would otherwise re-run a failed load by itself during the test
      retry: (_, _) => null,
      child: MaterialApp(home: page),
    );

void main() {
  late MockIncidentRepository repo;

  setUp(() => repo = MockIncidentRepository());

  Future<void> fillAndSubmit(WidgetTester tester) async {
    await tester.enterText(find.byType(TextFormField).at(0), 'Wet floor');
    await tester.enterText(find.byType(TextFormField).at(1), 'Near pantry');
    await tester.tap(find.text('Submit report'));
    await tester.pump();
  }

  testWidgets('leaving the page while the report is being sent does not crash', (tester) async {
    final pending = Completer<Incident>();
    when(() => repo.getMine()).thenAnswer((_) async => []);
    when(() => repo.report(title: 'Wet floor', description: 'Near pantry', severity: Severity.low))
        .thenAnswer((_) => pending.future);

    await tester.pumpWidget(wrap(const IncidentPage(), repo));
    await tester.pumpAndSettle();
    await fillAndSubmit(tester);

    await tester.pumpWidget(wrap(const SizedBox(), repo)); // user goes back
    await tester.pumpAndSettle();
    pending.complete(incident(1, 'Wet floor'));
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('reloads the whole list if it had failed to load before the report', (tester) async {
    var calls = 0;
    when(() => repo.getMine()).thenAnswer((_) async {
      if (calls++ == 0) throw ApiException('Cannot reach the server');
      return [incident(2, 'Wet floor'), incident(1, 'Older report')];
    });
    when(() => repo.report(title: 'Wet floor', description: 'Near pantry', severity: Severity.low))
        .thenAnswer((_) async => incident(2, 'Wet floor'));

    await tester.pumpWidget(wrap(const IncidentPage(), repo));
    await tester.pumpAndSettle();
    expect(find.text('Cannot reach the server'), findsOneWidget);

    await fillAndSubmit(tester);
    await tester.pumpAndSettle();

    expect(find.text('Older report', skipOffstage: false), findsOneWidget);
  });
}
