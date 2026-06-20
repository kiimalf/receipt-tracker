import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/models/transaction_model.dart';
import '../providers/transaction_repository_provider.dart';

final transactionProvider =
  FutureProvider<List<TransactionModel>>(
    (ref) async {
      final repository =
        ref.read(
          transactionRepositoryProvider
        );

      return repository.getTransaction();
  },
);