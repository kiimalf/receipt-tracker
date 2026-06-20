import 'package:flutter/material.dart';

class EmptyExpenseState extends StatelessWidget {
  const EmptyExpenseState({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.receipt_long),
          SizedBox(height: 16,),
          Text(
            'No Expenses Yet',
          ),
          SizedBox(height: 16,),
          Text(
            'Tap + to add your first expenses',
          ),
        ],
      ),
    );
  }
}