import 'package:intl/intl.dart';

// Format double as currency
String formatCurrency(double amount) {
  final formatter = NumberFormat.currency(symbol: '\$');
  return formatter.format(amount);
}

// Format date to MM/dd/yyyy
String formatDate(DateTime date) {
  return DateFormat('MM/dd/yyyy').format(date);
}

// Generate unique ID (optional, can use for Expense)
String generateId() {
  return DateTime.now().millisecondsSinceEpoch.toString();
}
