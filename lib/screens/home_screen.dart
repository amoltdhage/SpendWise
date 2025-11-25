import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';
import '../widgets/expense_list.dart';
import 'add_expense_screen.dart';
import 'expense_chart_screen.dart'; // New chart screen
import '../widgets/expense_chart.dart'; // For ChartRange enum

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Default chart range (used in chart screen if needed)
  ChartRange selectedRange = ChartRange.week;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ExpenseProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('SpendWise'),
        centerTitle: true,
        actions: [
          DropdownButton<String>(
            value: provider.currencySymbol,
            underline: const SizedBox(),
            icon: const Icon(Icons.attach_money, color: Colors.white),
            items: const [
              DropdownMenuItem(value: '₹', child: Text('₹')),
              DropdownMenuItem(value: '\$', child: Text('\$')),
              DropdownMenuItem(value: '€', child: Text('€')),
              DropdownMenuItem(value: '£', child: Text('£')),
            ],
            onChanged: (value) {
              if (value != null) provider.setCurrency(value);
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddExpenseScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          // Total Expenses Card
          Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Total Expenses'),
                      const SizedBox(height: 8),
                      Text(
                        '${provider.currencySymbol}${provider.totalExpenses.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  // Button to view chart
                  ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ExpenseChartScreen(
                            expenses: provider.expenses,
                          ),
                        ),
                      );
                    },
                    icon: const Icon(Icons.bar_chart),
                    label: const Text('View Chart'),
                  ),
                ],
              ),
            ),
          ),

          // Recent Transactions header
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'Recent Transactions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          // Scrollable transactions
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ExpenseList(
                expenses: provider.expenses,
                onEdit: (expense) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          AddExpenseScreen(expenseToEdit: expense),
                    ),
                  );
                },
                bottomPadding: 80,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
