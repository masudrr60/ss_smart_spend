import 'package:get/get.dart';
import '../models/expense.dart';
import '../services/storage_service.dart';

class ExpenseController extends GetxController {
  final RxDouble _monthlyBudget = 0.00.obs;
  final List<Expense> _expenses = <Expense>[].obs;

  double get monthlyBudget => _monthlyBudget.value;
  List<Expense> get expenses => _expenses.toList();

  double get totalSpending {
    return _expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }

  double get remainingFunds {
    return _monthlyBudget.value - totalSpending;
  }

  @override
  void onInit() {
    super.onInit();
    _loadData();
  }

  // Load data from shared preferences
  Future<void> _loadData() async {
    try {
      // Load expenses
      final expenses = await StorageService.loadExpenses();
      _expenses.assignAll(expenses);
      
      // Load monthly budget
      final budget = await StorageService.loadMonthlyBudget();
      _monthlyBudget.value = budget;
    } catch (e) {
      print('Error loading data: $e');
    }
  }

  // Save expenses to shared preferences
  Future<void> _saveExpenses() async {
    try {
      await StorageService.saveExpenses(_expenses.toList());
    } catch (e) {
      print('Error saving expenses: $e');
    }
  }

  // Save monthly budget to shared preferences
  Future<void> _saveMonthlyBudget() async {
    try {
      await StorageService.saveMonthlyBudget(_monthlyBudget.value);
    } catch (e) {
      print('Error saving monthly budget: $e');
    }
  }

  void addExpense(Expense expense) {
    _expenses.add(expense);
    _saveExpenses(); // Save after adding expense
  }

  void removeExpense(String id) {
    _expenses.removeWhere((expense) => expense.id == id);
    _saveExpenses(); // Save after removing expense
  }

  void setMonthlyBudget(double budget) {
    _monthlyBudget.value = budget;
    _saveMonthlyBudget(); // Save after setting budget
  }
  Future<void> logout() async {
    await StorageService.saveLoginStatus(false);
  }
}