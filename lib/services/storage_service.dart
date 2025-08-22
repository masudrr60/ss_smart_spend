import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/expense.dart';

class StorageService {
  static const String expensesKey = 'expenses';
  static const String monthlyBudgetKey = 'monthly_budget';
  static const String loginStatusKey = 'is_logged_in';

  // Save login status
  static Future<void> saveLoginStatus(bool isLoggedIn) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(loginStatusKey, isLoggedIn);
  }
  // Save/load expenses
  static Future<void> saveExpenses(List<Expense> expenses) async {
    final prefs = await SharedPreferences.getInstance();
    final expensesJson = expenses.map((e) => e.toJson()).toList();
    await prefs.setString(expensesKey, jsonEncode(expensesJson));
  }
  static Future<List<Expense>> loadExpenses() async {
    final prefs = await SharedPreferences.getInstance();//open the shared preferences
    final expensesString = prefs.getString(expensesKey);//get the string value associated with the key 'expenses'
    if (expensesString == null || expensesString.isEmpty) return [];
    try {
      final List<dynamic> jsonList = jsonDecode(expensesString);
      return jsonList.map((json) => Expense.fromJson(json)).toList();
    } catch (e) {
      // print('Error loading expenses: $e');
      return [];
    }
  }
  // Save/load monthly budget
  static Future<void> saveMonthlyBudget(double budget) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(monthlyBudgetKey, budget);
  }
  static Future<double> loadMonthlyBudget() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(monthlyBudgetKey) ?? 0.0;
  }
  // Get login status
  static Future<bool> getLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(loginStatusKey) ?? false;
  }
}
