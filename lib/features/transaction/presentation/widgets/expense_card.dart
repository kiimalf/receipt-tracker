import 'package:flutter/material.dart';
import 'package:receipt_tracker/features/transaction/data/models/transaction_model.dart';

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({
    super.key,
    required this.transaction,
    this.onTap,
  });

  final TransactionModel transaction;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        title: Text(
          transaction.merchantName,
        ),
        subtitle: Text(
          transaction.category,
        ),
        trailing: Text(
          '\$${transaction.amount}',
        ),
      ),
    );
  }
}