import 'package:flutter/material.dart';

const kPrimaryColor = Colors.indigo;
const kBackgroundColor = Color(0xFFF5F5F5);
const double kDefaultPadding = 16.0;

const Map<String, Color> categoryColors = {
  'Food': Colors.orange,
  'Transport': Colors.blue,
  'Shopping': Colors.pink,
  'Bills': Colors.green,
  'Entertainment': Colors.purple,
  'Others': Colors.grey,
};

const Map<String, IconData> categoryIcons = {
  'Food': Icons.fastfood,
  'Transport': Icons.directions_car,
  'Shopping': Icons.shopping_bag,
  'Bills': Icons.receipt_long,
  'Entertainment': Icons.movie,
  'Others': Icons.category,
};
