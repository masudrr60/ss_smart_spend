class Expense {
  final String id;
  final double amount;
  final DateTime date;
  final String notes;
  final String category;

  Expense({
    required this.id,
    required this.amount,
    required this.date,
    required this.notes,
    required this.category,
  });

  // Convert Expense to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'date': date.toIso8601String(),
      'notes': notes,
      'category': category,
    };
  }

  // Create Expense from JSON
  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      amount: json['amount'].toDouble(),
      date: DateTime.parse(json['date']),
      notes: json['notes'],
      category: json['category'],
    );
  }
} 