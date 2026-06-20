class TransactionModel {
  final String id;
  final String merchantName;
  final double amount;
  final String category;
  final String? notes;
  final DateTime transactionDate;

  const TransactionModel({
    required this.id,
    required this.merchantName,
    required this.amount,
    required this.category,
    this.notes,
    required this.transactionDate,
  });

  factory TransactionModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return TransactionModel(
      id: json['id'],
      merchantName: json['merchantName'],
      amount: (json['amount'] as num).toDouble(),
      category: json['category'],
      notes: json['notes'],
      transactionDate: DateTime.parse(json['transactionDate']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'merchantName': merchantName,
      'amount': amount,
      'category': category,
      'notes': notes,
      'transactionDate': transactionDate.toIso8601String(),
    };
  }
}