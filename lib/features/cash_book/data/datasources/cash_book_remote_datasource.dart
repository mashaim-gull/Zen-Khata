library;

import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/error/exceptions.dart' hide StorageException;
import '../models/cash_entry_model.dart';

class CashBookRemoteDataSource {
  const CashBookRemoteDataSource(this._client);
  final SupabaseClient _client;

  Future<List<CashEntryModel>> getCashEntries(String businessId) async {
    try {
      final res = await _client
          .from('cash_book_entries')
          .select()
          .eq('business_id', businessId)
          .eq('is_deleted', false)
          .order('entry_date', ascending: false)
          .order('created_at', ascending: false);
      return (res as List).map((e) => CashEntryModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> addCashEntry({
    required String businessId,
    required String type,
    required double amount,
    required String category,
    String? description,
    String? imagePath,
    required DateTime entryDate,
  }) async {
    try {
      await _client.from('cash_book_entries').insert({
        'business_id': businessId,
        'type': type,
        'amount': amount,
        'category': category,
        'description': description,
        'image_path': imagePath,
        'entry_date': entryDate.toIso8601String().split('T').first,
      });
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> updateCashEntry({
    required String id,
    required String type,
    required double amount,
    required String category,
    String? description,
    String? imagePath,
    required DateTime entryDate,
  }) async {
    try {
      await _client.from('cash_book_entries').update({
        'type': type,
        'amount': amount,
        'category': category,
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

  Future<void> softDeleteCashEntry(String id) async {
    try {
      await _client.from('cash_book_entries').update({
        'is_deleted': true,
      }).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> restoreCashEntry(String id) async {
    try {
      await _client.from('cash_book_entries').update({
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
      final path = '$uid/cash/$fileName';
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
