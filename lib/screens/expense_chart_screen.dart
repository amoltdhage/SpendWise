import 'package:flutter/material.dart';
import '../widgets/expense_chart.dart';
import '../models/expense.dart';

class ExpenseChartScreen extends StatefulWidget {
  final List<Expense> expenses;

  const ExpenseChartScreen({super.key, required this.expenses});

  @override
  State<ExpenseChartScreen> createState() => _ExpenseChartScreenState();
}

class _ExpenseChartScreenState extends State<ExpenseChartScreen> {
  ChartRange selectedRange = ChartRange.week;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Chart'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Range selection buttons
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => setState(() => selectedRange = ChartRange.week),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedRange == ChartRange.week
                        ? Colors.indigo
                        : Colors.grey.shade300,
                  ),
                  child: Text(
                    'Week',
                    style: TextStyle(
                      color: selectedRange == ChartRange.week
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => selectedRange = ChartRange.month),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedRange == ChartRange.month
                        ? Colors.indigo
                        : Colors.grey.shade300,
                  ),
                  child: Text(
                    'Month',
                    style: TextStyle(
                      color: selectedRange == ChartRange.month
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () => setState(() => selectedRange = ChartRange.year),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: selectedRange == ChartRange.year
                        ? Colors.indigo
                        : Colors.grey.shade300,
                  ),
                  child: Text(
                    'Year',
                    style: TextStyle(
                      color: selectedRange == ChartRange.year
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Chart
          SizedBox(
            height: 300,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ExpenseChart(
                expenses: widget.expenses,
                range: selectedRange,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
