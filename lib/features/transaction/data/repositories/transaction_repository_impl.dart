import 'package:receipt_tracker/features/transaction/data/models/transaction_model.dart';
import 'package:receipt_tracker/features/transaction/data/repositories/transaction_repository.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class TransactionRepositoryImpl 
    implements TransactionRepository {
  
  final SupabaseClient supabase;

  TransactionRepositoryImpl (
    this.supabase
  );

  @override
  Future<List<TransactionModel>>
  getTransaction() async{
    final response =
      await supabase 
        .from('transactions')
        .select()
        .order(
          'transaction_date',
          ascending: false,
        );
    
    return response 
      .map(
        (json) =>
          TransactionModel.fromJson(
            json,
          ),
      ).toList();
  }

  @override
  Future<void> addTransaction(
    TransactionModel transaction,
  ) async{
    await supabase
      .from('transactions')
      .insert(
        transaction.toJson(),
      );
  }

  @override
  Future<void> updateTransaction(
    TransactionModel transaction,
  ) async{
    await supabase
      .from('transactions')
      .update(
        transaction.toJson()
      ).eq(
        'id',
        transaction.id,
      );
  }

  @override
  Future<void> deleteTransaction(
    String id,
  ) async{
    await supabase
      .from('transactions')
      .delete()
      .eq('id', id);
  }
}
