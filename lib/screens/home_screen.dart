import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:smart_spend/login_screen.dart';
import '../controllers/expense_controller.dart';
import '../widgets/summary_card.dart';
import '../widgets/expense_item.dart';
import '../dialogs/add_expense_dialog.dart';
import '../dialogs/manage_budgets_dialog.dart';
import '../constants/categories.dart';
import '../models/expense.dart';

class HomeScreen extends GetView<ExpenseController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
      floatingActionButton: _buildFloatingActionButton(),
    );
  }
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.orange[500],
      title: Row(
        children: [
          Icon(
            Icons.wallet,
            color: Colors.black,
            size: 25,
          ),
          SizedBox(width: 6),
          Text(
            'Smart Spend',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
        ],
      ),
      actions: [
        SizedBox(width: 10),
        IconButton(
          style: IconButton.styleFrom(
            backgroundColor: Colors.orange[300],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          onPressed: _logout,
          icon: Icon(
            Icons.settings,
            color: Colors.black,
            size: 30,
          ),
          tooltip: 'Logout',
        ),

        SizedBox(width: 10),
      ],
    );
  }

  void _logout() async {
    await _showLogoutConfirmationDialog();
  }

  Future<void> _showLogoutConfirmationDialog() async {
    return showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            'Logout',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Text(
            'Are you sure you want to logout?',
            style: TextStyle(
                color: Colors.orange[800],
                fontSize: 16),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('No'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                await controller.logout();
                Get.offAll(LoginScreen());
              },
              child: Text(
                'Yes',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showManageBudgetsDialog() async {
    final double? budget = await ManageBudgetsDialog.show(Get.context!, controller.monthlyBudget);
    if (budget != null) {
      controller.setMonthlyBudget(budget);
    }
  }



  void _showCategoryBreakdown() {
    final Map<String, double> categorySpending = {};
    
    // Initialize all categories with 0
    for (String category in ExpenseCategories.categories) {
      categorySpending[category] = 0.0;
    }
    
    // Calculate spending by category
    for (Expense expense in controller.expenses) {
      categorySpending[expense.category] = (categorySpending[expense.category] ?? 0.0) + expense.amount;
    }
    showDialog(
      context: Get.context!,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: Text(
            'Category Breakdown',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Container(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Total: \$${controller.totalSpending}',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.red[800],
                  ),
                ),
                SizedBox(height: 16),
                ...categorySpending.entries.map((entry) {
                  final category = entry.key;
                  final amount = entry.value;
                  
                  return Padding(
                    padding: EdgeInsets.only(bottom: 12),
                    child: Row(
                      children: [
                        Icon(
                          ExpenseCategories.categoryIcons[category],
                          color: ExpenseCategories.categoryColors[category],
                          size: 20,
                        ),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            category,
                            style: TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ),
                        Text(
                          '\$${amount.toStringAsFixed(0)}',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBody() {
    return Padding(
      padding: EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 20),
          _buildSummaryCards(),
          SizedBox(height: 30),
          _buildExpensesSection(),
        ],
      ),
    );
  }

  Widget _buildSummaryCards() {
    return Obx(() => Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: _showCategoryBreakdown,
            child: SummaryCard(
              title: 'Total Spend',
              value: '\$${controller.totalSpending.toStringAsFixed(0)}',
              icon: Icons.attach_money,
              iconColor: Colors.red[800]!,
              valueColor: Colors.red[800]!,
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: GestureDetector(
            onTap: _showManageBudgetsDialog,
            child: SummaryCard(
              title: 'Monthly Budget',
              value: '\$${controller.monthlyBudget.toStringAsFixed(0)}',
              icon: Icons.account_balance_wallet,
              valueColor: Colors.green[600]!,
              iconColor: Colors.green[600]!,
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: SummaryCard(
            title: 'Left to Spend',
            value: '\$${controller.remainingFunds.toStringAsFixed(0)}',
            icon: Icons.savings,
            valueColor: Colors.orange[400]!,
            iconColor: Colors.orange[400]!,
          ),
        ),
      ],
    ));
  }

  Widget _buildExpensesSection() {
    return Expanded(
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: [
            BoxShadow(
              color: Colors.grey,
              spreadRadius: 1,
              blurRadius: 3,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Recent Expenses',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 16),
            Expanded(
              child: _buildExpensesList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpensesList() {
    return Obx(() {
      if (controller.expenses.isEmpty) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.receipt_long,
              size: 100,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'No expenses yet. Add your first expense!',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 18,
              ),
            ),
          ],
        );
      } else {
        return ListView.builder(
          itemCount: controller.expenses.length,
          itemBuilder: (context, index) {
            final expense = controller.expenses.toList().reversed.toList()[index];
            return ExpenseItem(
              expense: expense,
              index: index,
              onEdit: () => controller.removeExpense(expense.id),
            );
          },
        );
      }
    });
  }
  Widget _buildFloatingActionButton() {
    return FloatingActionButton.extended(
      onPressed: _showAddExpenseDialog,
      backgroundColor: Colors.orange[500],
      foregroundColor: Colors.black,
      icon: Icon(Icons.add),
      label: Text('Add Expense'),
    );
  }
  void _showAddExpenseDialog() async {
    final expense = await AddExpenseDialog.show(Get.context!);
    if (expense != null) {
      controller.addExpense(expense);
    }
  }
}
