import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:receipt_tracker/features/transaction/providers/transaction_provider.dart';
import '../providers/transaction_repository_provider.dart';
import '../data/repositories/transaction_repository.dart';
import '../data/models/transaction_model.dart';

class TransactionNotifier
    extends AsyncNotifier<void> {
  
  late final TransactionRepository
    _repository;
  
  @override
  Future<void> build() async{
    _repository = ref.read(
      transactionRepositoryProvider,
    );
  }

  Future<void> addTransaction(
    TransactionModel transaction,
  ) async {
    state = const AsyncLoading();

    try {
      await _repository
        .addTransaction(transaction);
      
      ref.invalidate(
        transactionProvider,
      );

      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> updateTransaction(
    TransactionModel transaction,
  ) async {
    state = const AsyncLoading();

    try {
      await _repository
        .updateTransaction(transaction);
      
      ref.invalidate(
        transactionProvider,
      );

      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> deleteTransaction(
    String id,
  ) async {
    state = const AsyncLoading();

    try {
      await _repository
        .deleteTransaction(id);
      
      ref.invalidate(
        transactionProvider,
      );

      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
  
}