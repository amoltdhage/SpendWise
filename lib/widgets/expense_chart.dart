import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/expense.dart';

/// Enum for selecting chart range
enum ChartRange { week, month, year }

/// Helper function to group expenses based on the selected range
Map<String, double> groupExpenses(List<Expense> expenses, ChartRange range) {
  final Map<String, double> grouped = {};

  switch (range) {
    case ChartRange.week:
      final now = DateTime.now();
      for (int i = 6; i >= 0; i--) {
        final day = now.subtract(Duration(days: i));
        grouped['${day.day}/${day.month}'] = 0;
      }
      for (var e in expenses) {
        final key = '${e.date.day}/${e.date.month}';
        if (grouped.containsKey(key)) grouped[key] = (grouped[key] ?? 0) + e.amount;
      }
      break;

    case ChartRange.month:
      final now = DateTime.now();
      final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
      for (int i = 1; i <= daysInMonth; i++) grouped['$i/${now.month}'] = 0;
      for (var e in expenses) {
        if (e.date.month == now.month && e.date.year == now.year) {
          final key = '${e.date.day}/${e.date.month}';
          grouped[key] = (grouped[key] ?? 0) + e.amount;
        }
      }
      break;

    case ChartRange.year:
      for (int i = 1; i <= 12; i++) grouped['$i/${DateTime.now().year}'] = 0;
      for (var e in expenses) {
        final key = '${e.date.month}/${e.date.year}';
        if (grouped.containsKey(key)) grouped[key] = (grouped[key] ?? 0) + e.amount;
      }
      break;
  }

  return grouped;
}

/// ExpenseChart Widget
class ExpenseChart extends StatelessWidget {
  final List<Expense> expenses;
  final ChartRange range;

  const ExpenseChart({super.key, required this.expenses, required this.range});

  @override
  Widget build(BuildContext context) {
    final grouped = groupExpenses(expenses, range);

    if (grouped.isEmpty) return const Center(child: Text('No data to show'));

    final maxY = grouped.values.isNotEmpty
        ? grouped.values.reduce((a, b) => a > b ? a : b) * 1.2
        : 100.0;

    final barWidth = 30.0;
    final chartWidth = MediaQuery.of(context).size.width;

    return SizedBox(
      width: chartWidth,
      height: 300,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: maxY,
          barTouchData: BarTouchData(
            enabled: true,
            touchTooltipData: BarTouchTooltipData(
              tooltipPadding: const EdgeInsets.all(6),
              tooltipMargin: 8,
              getTooltipItem: (group, groupIndex, rod, rodIndex) {
                final date = grouped.keys.elementAt(group.x.toInt());
                final amount = rod.toY;
                return BarTooltipItem(
                  '$date\n₹${amount.toStringAsFixed(2)}',
                  const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
          ),
          titlesData: FlTitlesData(
            leftTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 40,
                interval: maxY / 5,
                getTitlesWidget: (value, meta) {
                  return Text(
                    value.toInt().toString(),
                    style: const TextStyle(fontSize: 12),
                  );
                },
              ),
            ),
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                reservedSize: 35,
                getTitlesWidget: (value, meta) {
                  int index = value.toInt();
                  if (index >= 0 && index < grouped.keys.length) {
                    final dateStr = grouped.keys.elementAt(index);
                    return Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        dateStr,
                        style: const TextStyle(fontSize: 12),
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
            ),
          ),
          gridData: FlGridData(
            show: true,
            horizontalInterval: maxY / 5,
            getDrawingHorizontalLine: (value) =>
                FlLine(color: Colors.indigo.shade100, strokeWidth: 1),
          ),
          borderData: FlBorderData(
            show: true,
            border: Border.all(color: Colors.indigo.shade200),
          ),
          barGroups: grouped.entries.toList().asMap().entries.map((e) {
            return BarChartGroupData(
              x: e.key,
              barRods: [
                BarChartRodData(
                  toY: e.value.value,
                  color: Colors.indigo,
                  width: barWidth,
                  borderRadius: BorderRadius.circular(6),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
