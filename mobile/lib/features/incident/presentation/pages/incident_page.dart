import 'package:auto_route/auto_route.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../core/network/api_exception.dart';
import '../../data/models/incident.dart';
import '../providers/incident_providers.dart';

/// Report a workplace incident + see my previous reports and their status.
@RoutePage()
class IncidentPage extends ConsumerStatefulWidget {
  const IncidentPage({super.key});

  @override
  ConsumerState<IncidentPage> createState() => _IncidentPageState();
}

class _IncidentPageState extends ConsumerState<IncidentPage> {
  final _formKey = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _description = TextEditingController();
  Severity _severity = Severity.low;
  bool _sending = false;

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    // client-side validation first (same rules as CreateIncidentRequest.java)
    if (!_formKey.currentState!.validate()) return;
    setState(() => _sending = true);
    try {
      await ref.read(myIncidentsProvider.notifier).report(
            title: _title.text.trim(),
            description: _description.text.trim(),
            severity: _severity,
          );
      if (!mounted) return; // page closed: the text controllers are already disposed
      _title.clear();
      _description.clear();
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Incident reported')));
    } on ApiException catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      if (mounted) setState(() => _sending = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final incidents = ref.watch(myIncidentsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Report an incident')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _title,
                  maxLength: 120,
                  decoration: const InputDecoration(labelText: 'Title', border: OutlineInputBorder()),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Title is required' : null,
                ),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _description,
                  maxLength: 2000,
                  maxLines: 4,
                  decoration: const InputDecoration(labelText: 'What happened?', border: OutlineInputBorder()),
                  validator: (v) => (v == null || v.trim().isEmpty) ? 'Description is required' : null,
                ),
                const SizedBox(height: 8),
                SegmentedButton<Severity>(
                  segments: const [
                    ButtonSegment(value: Severity.low, label: Text('Low')),
                    ButtonSegment(value: Severity.medium, label: Text('Medium')),
                    ButtonSegment(value: Severity.high, label: Text('High')),
                  ],
                  selected: {_severity},
                  onSelectionChanged: (s) => setState(() => _severity = s.first),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _sending ? null : _submit,
                  child: Text(_sending ? 'Sending…' : 'Submit report'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Text('My reports', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          incidents.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Text(e.toString()),
            data: (items) => items.isEmpty
                ? const Text('No reports yet.')
                : Column(children: [for (final item in items) _IncidentTile(incident: item)]),
          ),
        ],
      ),
    );
  }
}

class _IncidentTile extends StatelessWidget {
  const _IncidentTile({required this.incident});

  final Incident incident;

  @override
  Widget build(BuildContext context) {
    final status = switch (incident.status) {
      IncidentStatus.open => 'Open',
      IncidentStatus.inReview => 'In review',
      IncidentStatus.resolved => 'Resolved',
    };
    return Card(
      child: ListTile(
        title: Text(incident.title),
        subtitle: Text('${incident.severity.name.toUpperCase()} · '
            '${DateFormat('d MMM, HH:mm').format(incident.createdAt.toLocal())}'),
        trailing: Chip(label: Text(status)),
      ),
    );
  }
}
