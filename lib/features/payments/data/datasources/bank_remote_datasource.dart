library;

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/error/exceptions.dart';
import '../models/bank_account_model.dart';

class BankRemoteDataSource {
  const BankRemoteDataSource(this._client);
  final SupabaseClient _client;

  Future<List<BankAccountModel>> getBankAccounts(String businessId) async {
    try {
      final res = await _client
          .from('banks')
          .select()
          .eq('business_id', businessId)
          .order('created_at', ascending: false);
      return (res as List).map((e) => BankAccountModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> addBankAccount(BankAccountModel account) async {
    try {
      await _client.from('banks').insert({
        'id': account.id,
        'business_id': account.businessId,
        'bank_name': account.bankName,
        'branch': account.branch,
        'balance': account.balance,
      });
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> updateBankBalance(String id, double newBalance) async {
    try {
      await _client.from('banks').update({
        'balance': newBalance,
      }).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> deleteBankAccount(String id) async {
    try {
      await _client.from('banks').delete().eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
