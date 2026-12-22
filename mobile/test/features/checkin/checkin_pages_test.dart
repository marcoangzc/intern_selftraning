import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:wellness_app/core/network/api_exception.dart';
import 'package:wellness_app/features/checkin/data/checkin_repository.dart';
import 'package:wellness_app/features/checkin/data/models/mood_check_in.dart';
import 'package:wellness_app/features/checkin/presentation/pages/checkin_page.dart';
import 'package:wellness_app/features/checkin/presentation/pages/history_page.dart';

/// Fake repository: no HTTP, we decide what it returns in each test.
class MockCheckInRepository extends Mock implements CheckInRepository {}

/// Wraps a page in ProviderScope (with the repository overridden) + MaterialApp.
Widget wrap(Widget page, CheckInRepository repo) => ProviderScope(
      overrides: [checkInRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(home: Scaffold(body: page)),
    );

MoodCheckIn checkIn(int id, int mood, String date, {String? note}) => MoodCheckIn(
      id: id,
      employeeId: 'emp-001',
      mood: mood,
      note: note,
      checkInDate: DateTime.parse(date),
      createdAt: DateTime.parse('${date}T08:00:00Z'),
    );

void main() {
  late MockCheckInRepository repo;

  setUp(() => repo = MockCheckInRepository());

  group('HistoryPage', () {
    testWidgets('shows one row per check-in', (tester) async {
      when(() => repo.getHistory(days: 30)).thenAnswer((_) async => [
            checkIn(2, 5, '2026-01-15', note: 'Team lunch'),
            checkIn(1, 2, '2026-01-14'),
          ]);

      await tester.pumpWidget(wrap(const HistoryPage(), repo));
      expect(find.byType(CircularProgressIndicator), findsOneWidget); // loading first
      await tester.pumpAndSettle();

      expect(find.byType(ListTile), findsNWidgets(2));
      expect(find.text('Team lunch'), findsOneWidget);
      expect(find.text('Bad'), findsOneWidget); // mood 2 without note shows the label
    });

    testWidgets('shows error and retry button when the API fails', (tester) async {
      when(() => repo.getHistory(days: 30)).thenThrow(ApiException('Cannot reach the server'));

      await tester.pumpWidget(wrap(const HistoryPage(), repo));
      await tester.pumpAndSettle();

      expect(find.text('Cannot reach the server'), findsOneWidget);
      expect(find.text('Retry'), findsOneWidget);
    });
  });

  group('CheckInPage', () {
    testWidgets('submit is disabled until a mood is picked, then sends it', (tester) async {
      when(() => repo.submitCheckIn(mood: 4, note: 'feeling ok'))
          .thenAnswer((_) async => checkIn(9, 4, '2026-01-15'));

      await tester.pumpWidget(wrap(const CheckInPage(), repo));

      FilledButton button() => tester.widget<FilledButton>(find.byKey(const Key('submit-checkin')));
      expect(button().onPressed, isNull);

      await tester.tap(find.byKey(const Key('mood-4')));
      await tester.enterText(find.byKey(const Key('note-field')), 'feeling ok');
      await tester.pump();
      expect(button().onPressed, isNotNull);

      await tester.tap(find.byKey(const Key('submit-checkin')));
      await tester.pumpAndSettle();

      verify(() => repo.submitCheckIn(mood: 4, note: 'feeling ok')).called(1);
      expect(find.text('Check-in saved. Thank you!'), findsOneWidget);
    });

    testWidgets('shows the backend message when already checked in', (tester) async {
      when(() => repo.submitCheckIn(mood: 3, note: ''))
          .thenThrow(ApiException('You have already checked in today', statusCode: 409));

      await tester.pumpWidget(wrap(const CheckInPage(), repo));
      await tester.tap(find.byKey(const Key('mood-3')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('submit-checkin')));
      await tester.pumpAndSettle();

      expect(find.text('You have already checked in today'), findsOneWidget);
    });

    testWidgets('an old error is gone when the page is opened again (e.g. by the next user)', (tester) async {
      when(() => repo.submitCheckIn(mood: 3, note: ''))
          .thenThrow(ApiException('You have already checked in today', statusCode: 409));

      await tester.pumpWidget(wrap(const CheckInPage(), repo));
      await tester.tap(find.byKey(const Key('mood-3')));
      await tester.pump();
      await tester.tap(find.byKey(const Key('submit-checkin')));
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('submit-error')), findsOneWidget);

      await tester.pumpWidget(wrap(const SizedBox(), repo)); // log out
      await tester.pumpAndSettle();
      await tester.pumpWidget(wrap(const CheckInPage(), repo)); // someone else logs in
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('submit-error')), findsNothing);
    });
  });
}
