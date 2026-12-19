import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../providers/checkin_providers.dart';
import '../widgets/mood_selector.dart';

/// Tab 1: daily mood check-in form.
@RoutePage()
class CheckInPage extends ConsumerStatefulWidget {
  const CheckInPage({super.key});

  @override
  ConsumerState<CheckInPage> createState() => _CheckInPageState();
}

class _CheckInPageState extends ConsumerState<CheckInPage> {
  int? _mood;
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final ok = await ref
        .read(submitCheckInControllerProvider.notifier)
        .submit(mood: _mood!, note: _note.text);
    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Check-in saved. Thank you!')));
      setState(() => _mood = null);
      _note.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final submitState = ref.watch(submitCheckInControllerProvider);
    final isLoading = submitState.isLoading;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('How are you feeling today?', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 20),
        MoodSelector(selected: _mood, onChanged: (m) => setState(() => _mood = m)),
        const SizedBox(height: 20),
        TextField(
          key: const Key('note-field'),
          controller: _note,
          maxLength: 500,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Anything you want to share? (optional)',
            border: OutlineInputBorder(),
          ),
        ),
        if (submitState.hasError) ...[
          Text(
            submitState.error.toString(),
            key: const Key('submit-error'),
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
          const SizedBox(height: 8),
        ],
        FilledButton(
          key: const Key('submit-checkin'),
          onPressed: (_mood == null || isLoading) ? null : _submit,
          child: Text(isLoading ? 'Saving…' : 'Submit check-in'),
        ),
      ],
    );
  }
}
