import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/expense.dart';
import '../providers/expense_provider.dart';

final Map<String, Color> categoryColors = {
  'Food': Colors.orange,
  'Transport': Colors.blue,
  'Shopping': Colors.purple,
  'Others': Colors.grey,
};

final Map<String, IconData> categoryIcons = {
  'Food': Icons.fastfood,
  'Transport': Icons.directions_car,
  'Shopping': Icons.shopping_bag,
  'Others': Icons.money,
};

class ExpenseList extends StatelessWidget {
  final List<Expense> expenses;
  final void Function(Expense) onEdit;
  final double bottomPadding; // new optional parameter

  const ExpenseList({
    super.key,
    required this.expenses,
    required this.onEdit,
    this.bottomPadding = 16, // default if not provided
  });

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ExpenseProvider>(context);

    if (expenses.isEmpty) {
      return const Center(
        child: Text(
          'No Expenses Added',
          style: TextStyle(fontSize: 16, color: Colors.black54),
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.only(bottom: bottomPadding),
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        final expense = expenses[expenses.length - 1 - index];
        final category = expense.category.isNotEmpty ? expense.category : 'Others';

        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 2,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: categoryColors[category]!.withOpacity(0.2),
              child: Icon(categoryIcons[category], color: categoryColors[category]),
            ),
            title: Text(
              expense.title.isNotEmpty ? expense.title : 'Untitled',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(DateFormat('dd MMM yyyy').format(expense.date)),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${provider.currencySymbol}${expense.amount.toStringAsFixed(2)}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(width: 12),
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.indigo),
                  onPressed: () => onEdit(expense),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () async {
                    final confirmed = await showDialog<bool>(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: const Text('Confirm Delete'),
                        content: const Text('Are you sure to delete this expense?'),
                        actions: [
                          TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Cancel')),
                          TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('Delete')),
                        ],
                      ),
                    );

                    if (confirmed == true) {
                      provider.removeExpense(expense.id);
                    }
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
