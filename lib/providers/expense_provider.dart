import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../services/local_storage.dart';

class ExpenseProvider with ChangeNotifier {
  final List<Expense> _expenses = [];

  List<Expense> get expenses => _expenses;

  double get totalExpenses =>
      _expenses.fold(0, (sum, item) => sum + item.amount);

  String currencySymbol = '₹';

  ExpenseProvider() {
    _loadExpenses();
  }

  void setCurrency(String symbol) {
    currencySymbol = symbol;
    notifyListeners();
  }

  void addExpense(Expense expense) {
    _expenses.add(expense);
    _saveExpenses();
    notifyListeners();
  }

  void removeExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
    _saveExpenses();
    notifyListeners();
  }

  Future<void> _saveExpenses() async {
    await LocalStorageService.saveExpenses(_expenses);
  }

  Future<void> _loadExpenses() async {
    final loaded = await LocalStorageService.loadExpenses();
    _expenses.addAll(loaded);
    notifyListeners();
  }
}
