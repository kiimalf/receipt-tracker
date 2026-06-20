import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/repositories/transaction_repository.dart';
import '../data/repositories/transaction_repository_impl.dart';

final transactionRepositoryProvider =
    Provider<TransactionRepository>((ref) {

  return TransactionRepositoryImpl(
    Supabase.instance.client,
  );
});