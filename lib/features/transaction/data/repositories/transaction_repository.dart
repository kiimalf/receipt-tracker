import '../models/transaction_model.dart';

abstract class TransactionRepository {
  Future<List<TransactionModel>> getTransaction();

  Future<void> addTransaction(
    TransactionModel transaction,
  );

  Future<void> updateTransaction(
    TransactionModel transaction,
  );

  Future<void> deleteTransaction(
    String id,
  );
}

