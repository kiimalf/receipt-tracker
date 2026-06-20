import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:receipt_tracker/features/transaction/providers/transaction_provider.dart';
import 'package:receipt_tracker/features/transaction/presentation/widgets/empty_expense_state.dart';
import 'package:receipt_tracker/features/transaction/presentation/widgets/expense_card.dart';

class TransactionPage extends ConsumerWidget {
  const TransactionPage ({super.key});

  @override
  Widget build(
    BuildContext context,
    WidgetRef ref,
  ) {
    final transactionAsync =
      ref.watch(transactionProvider);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transaction Page'),
      ),
      body: transactionAsync.when(
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),

        error: (e, st) => Center(
          child: Text(e.toString()),
        ),

        data: (transactionAsync) {
          if (transactionAsync.isEmpty) {
            return const EmptyExpenseState();
          }

          return ListView.builder(
            itemCount: transactionAsync.length,
            itemBuilder: (context, index) {
              final transaction = transactionAsync[index];

              return ExpenseCard(
                transaction: transaction,

                onTap: () {
                  context.go('/expense/detail');
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.go('/expense/form');
        },
        child: const Icon(
          Icons.add,
        ),
      ),
    );
  }
}