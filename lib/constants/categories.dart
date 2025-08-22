import 'package:flutter/material.dart';

class ExpenseCategories {
  static List<String> categories = [
    'Food',
    'Transport',
    'Education',
    'Utility',
    'Health',
    'Entertainment',
    'Other',
  ];

  static Map<String, IconData> categoryIcons = {
    'Food': Icons.restaurant,
    'Transport': Icons.directions_car,
    'Education': Icons.school,
    'Utility': Icons.lightbulb,
    'Health': Icons.local_hospital,
    'Entertainment': Icons.movie,
    'Other': Icons.more_horiz,
  };

  static final Map<String, Color> categoryColors = {
    'Food': Colors.orange[600]!,
    'Transport': Colors.blue,
    'Education': Colors.indigo,
    'Utility': Colors.green,
    'Health': Colors.red,
    'Entertainment': Colors.pink,
    'Other': Colors.grey,
  };
}
