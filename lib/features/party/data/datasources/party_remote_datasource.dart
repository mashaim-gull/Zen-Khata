library;

import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/error/exceptions.dart' hide StorageException;
import '../models/party_model.dart';
import '../models/transaction_model.dart';

class PartyRemoteDataSource {
  const PartyRemoteDataSource(this._client);
  final SupabaseClient _client;

  Future<String?> getOrCreateBusiness() async {
    try {
      final res = await _client.rpc('get_or_create_business');
      return res as String?;
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<List<PartyModel>> getParties(String businessId) async {
    try {
      final res = await _client
          .from('parties')
          .select()
          .eq('business_id', businessId)
          .eq('is_deleted', false)
          .order('name', ascending: true);
      return (res as List).map((e) => PartyModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<PartyModel?> getParty(String partyId) async {
    try {
      final res = await _client
          .from('parties')
          .select()
          .eq('id', partyId)
          .maybeSingle();
      if (res == null) return null;
      return PartyModel.fromJson(res);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> addParty({
    required String businessId,
    required String name,
    required String type,
    String? phone,
    required double openingBalance,
  }) async {
    try {
      await _client.from('parties').insert({
        'business_id': businessId,
        'name': name,
        'type': type,
        'phone': phone,
        'opening_balance': openingBalance,
        'balance': openingBalance,
      });
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> updateParty({
    required String id,
    required String name,
    required String type,
    String? phone,
  }) async {
    try {
      await _client.from('parties').update({
        'name': name,
        'type': type,
        'phone': phone,
      }).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> softDeleteParty(String id) async {
    try {
      await _client.from('parties').update({
        'is_deleted': true,
      }).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<List<TransactionModel>> getPartyLedger(String partyId) async {
    try {
      final res = await _client
          .from('transactions')
          .select()
          .eq('party_id', partyId)
          .eq('is_deleted', false)
          .order('entry_date', ascending: false)
          .order('created_at', ascending: false);
      return (res as List).map((e) => TransactionModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> addTransaction({
    required String businessId,
    required String partyId,
    required String type,
    required double amount,
    String? description,
    String? imagePath,
    required DateTime entryDate,
  }) async {
    try {
      await _client.from('transactions').insert({
        'business_id': businessId,
        'party_id': partyId,
        'type': type,
        'amount': amount,
        'description': description,
        'image_path': imagePath,
        'source': 'manual',
        'entry_date': entryDate.toIso8601String().split('T').first,
      });
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> updateTransaction({
    required String id,
    required String type,
    required double amount,
    String? description,
    String? imagePath,
    required DateTime entryDate,
  }) async {
    try {
      await _client.from('transactions').update({
        'type': type,
        'amount': amount,
        'description': description,
        'image_path': imagePath,
        'entry_date': entryDate.toIso8601String().split('T').first,
      }).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> softDeleteTransaction(String id) async {
    try {
      await _client.from('transactions').update({
        'is_deleted': true,
      }).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> restoreTransaction(String id) async {
    try {
      await _client.from('transactions').update({
        'is_deleted': false,
      }).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<String> uploadReceipt({
    required String uid,
    required List<int> imageBytes,
    required String fileName,
  }) async {
    try {
      final path = '$uid/$fileName';
      await _client.storage.from('transaction-receipts').uploadBinary(
            path,
            Uint8List.fromList(imageBytes),
            fileOptions: const FileOptions(
              contentType: 'image/jpeg',
              upsert: true,
            ),
          );
      return path;
    } on StorageException catch (e) {
      throw ServerException(message: 'Storage upload failed: ${e.message}');
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
