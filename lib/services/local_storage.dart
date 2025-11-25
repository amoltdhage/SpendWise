import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/expense.dart';

class LocalStorageService {
  static const String _expensesKey = 'expenses';

  static Future<void> saveExpenses(List<Expense> expenses) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> encoded = expenses.map((e) => jsonEncode({
          'id': e.id,
          'title': e.title,
          'amount': e.amount,
          'date': e.date.toIso8601String(),
          'category': e.category,
        })).toList();
    await prefs.setStringList(_expensesKey, encoded);
  }

  static Future<List<Expense>> loadExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? encoded = prefs.getStringList(_expensesKey);
    if (encoded == null) return [];
    return encoded.map((e) {
      final map = jsonDecode(e);
      return Expense(
        id: map['id'],
        title: map['title'],
        amount: (map['amount'] as num).toDouble(),
        date: DateTime.parse(map['date']),
        category: map['category'] ?? 'Others',
      );
    }).toList();
  }

  static Future<void> clearExpenses() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_expensesKey);
  }
}
