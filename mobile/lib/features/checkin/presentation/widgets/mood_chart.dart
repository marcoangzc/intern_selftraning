import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/mood_check_in.dart';

/// Line chart of mood (1..5) over time. Expects any order; sorts oldest -> newest itself.
class MoodChart extends StatelessWidget {
  const MoodChart({super.key, required this.checkIns});

  final List<MoodCheckIn> checkIns;

  @override
  Widget build(BuildContext context) {
    final sorted = [...checkIns]..sort((a, b) => a.checkInDate.compareTo(b.checkInDate));
    final color = Theme.of(context).colorScheme.primary;
    final dateFormat = DateFormat('d/M');

    return LineChart(
      LineChartData(
        minY: 1,
        maxY: 5,
        gridData: const FlGridData(drawVerticalLine: false),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(),
          rightTitles: const AxisTitles(),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true, interval: 1, reservedSize: 28),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1,
              getTitlesWidget: (value, meta) {
                final i = value.toInt();
                if (i < 0 || i >= sorted.length || value != i.toDouble()) return const SizedBox.shrink();
                return Text(dateFormat.format(sorted[i].checkInDate), style: const TextStyle(fontSize: 10));
              },
            ),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: [
              for (var i = 0; i < sorted.length; i++) FlSpot(i.toDouble(), sorted[i].mood.toDouble()),
            ],
            color: color,
            barWidth: 3,
            isCurved: true,
            preventCurveOverShooting: true,
            belowBarData: BarAreaData(show: true, color: color.withValues(alpha: 0.12)),
          ),
        ],
      ),
    );
  }
}
