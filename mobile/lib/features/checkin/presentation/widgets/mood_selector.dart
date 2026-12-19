import 'package:material_ui/material_ui.dart';

/// Labels and emoji for mood 1..5, shared by the form, the list and the chart.
const moodEmoji = {1: '😫', 2: '😕', 3: '😐', 4: '🙂', 5: '😄'};
const moodLabel = {1: 'Very bad', 2: 'Bad', 3: 'Okay', 4: 'Good', 5: 'Great'};

/// Row of 5 tappable faces. Stateless: the parent owns the selected value.
class MoodSelector extends StatelessWidget {
  const MoodSelector({super.key, required this.selected, required this.onChanged});

  final int? selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        for (final mood in moodEmoji.keys)
          InkWell(
            key: Key('mood-$mood'),
            borderRadius: BorderRadius.circular(12),
            onTap: () => onChanged(mood),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: selected == mood ? scheme.primaryContainer : null,
              ),
              child: Column(
                children: [
                  Text(moodEmoji[mood]!, style: const TextStyle(fontSize: 32)),
                  Text(moodLabel[mood]!, style: Theme.of(context).textTheme.labelSmall),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
