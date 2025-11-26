import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/expense_provider.dart';
import 'expense_card.dart';
import '../screens/add_expense_screen.dart';

class ExpenseList extends StatelessWidget {
  const ExpenseList({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ExpenseProvider>(context);
    final expenses = provider.expenses;

    if (expenses.isEmpty) {
      return const Center(
        child: Text(
          'No expenses added yet. Click + to add.',
          style: TextStyle(fontSize: 16),
        ),
      );
    }

    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (context, index) {
        final e = expenses[index];

        return ExpenseCard(
          expense: e,
          onEdit: () {
            // Navigate to AddExpenseScreen to edit the selected expense
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AddExpenseScreen(expenseToEdit: e),
              ),
            );
          },
          onDelete: () {
            provider.removeExpense(e.id);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Expense deleted successfully'),
                duration: Duration(seconds: 2),
              ),
            );
          },
        );
      },
    );
  }
}
