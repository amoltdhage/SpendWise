import 'package:flutter/material.dart';
import '../models/expense.dart';
import '../services/local_storage.dart';
import '../services/currency_service.dart';

class ExpenseProvider with ChangeNotifier {
  List<Expense> _expenses = [];
  List<Expense> get expenses => _expenses;

  String currencySymbol = '₹'; // default
  Map<String, double>? _rates;
  bool ratesLoaded = false;

  ExpenseProvider() {
    _init();
  }

  Future<void> _init() async {
    _expenses = await LocalStorageService.loadExpenses();
    final savedCurrency = await LocalStorageService.loadCurrency();
    if (savedCurrency != null) currencySymbol = savedCurrency;

    try {
      _rates = await CurrencyService.fetchRates();
      ratesLoaded = true;
    } catch (_) {
      ratesLoaded = false;
      _rates = null;
    }

    notifyListeners();
  }

  double convert(double amountInBase) {
    if (!ratesLoaded || _rates == null) return amountInBase;
    final code = _symbolToCode(currencySymbol);
    return (_rates![code] ?? 1) * amountInBase;
  }

  double get totalExpenses {
    double sum = 0;
    for (var e in _expenses) sum += convert(e.amount);
    return sum;
  }

  Future<void> setCurrency(String symbol) async {
    currencySymbol = symbol;
    await LocalStorageService.saveCurrency(symbol);
    notifyListeners();
  }

  void addExpense(Expense e) {
    _expenses.add(e);
    LocalStorageService.saveExpenses(_expenses);
    notifyListeners();
  }

  void updateExpense(Expense e) {
    final idx = _expenses.indexWhere((ex) => ex.id == e.id);
    if (idx != -1) {
      _expenses[idx] = e;
      LocalStorageService.saveExpenses(_expenses);
      notifyListeners();
    }
  }

  void removeExpense(String id) {
    _expenses.removeWhere((e) => e.id == id);
    LocalStorageService.saveExpenses(_expenses);
    notifyListeners();
  }

  String _symbolToCode(String symbol) {
    switch (symbol) {
      case '₹':
        return 'INR';
      case '\$':
        return 'USD';
      case '€':
        return 'EUR';
      case '£':
        return 'GBP';
      default:
        return 'INR';
    }
  }
}
