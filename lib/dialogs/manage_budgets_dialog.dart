import 'package:flutter/material.dart';

class ManageBudgetsDialog {
  static Future<double?> show(BuildContext context, double currentBudget) {
    final TextEditingController budgetController = TextEditingController(
      text: currentBudget > 0 ? currentBudget.toStringAsFixed(0) : '',
    );
    return showDialog<double>(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title:  Text(
            'Manage Budgets',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text(
                'Set your monthly spending limits to stay on track.',
                style: TextStyle(
                  color: Colors.orange,
                  fontSize: 14,
                ),
              ),
               SizedBox(height: 16),
               Text(
                'Total Monthly Budget',
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
               SizedBox(height: 8),
              TextField(
                controller: budgetController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding:  EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child:  Text('Cancel', style: TextStyle(color: Colors.red),),
            ),
            ElevatedButton(
              onPressed: () {
                final budget = double.tryParse(budgetController.text) ?? 0.0;
                if (budget > 0) {
                  Navigator.of(context).pop(budget);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(
                      content: Text('Please enter a valid budget amount'),
                      backgroundColor: Colors.red,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orange,
                foregroundColor: Colors.white,
              ),
              child: Text('Save Budgets'),
            ),
          ],
        );
      },
    );
  }
}