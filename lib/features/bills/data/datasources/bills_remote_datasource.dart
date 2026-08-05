library;

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/error/exceptions.dart';
import '../models/bill_model.dart';
import '../models/bill_item_model.dart';

class BillsRemoteDataSource {
  const BillsRemoteDataSource(this._client);
  final SupabaseClient _client;

  Future<List<BillModel>> getBills(String businessId) async {
    try {
      final res = await _client
          .from('bills')
          .select()
          .eq('business_id', businessId)
          .eq('is_deleted', false)
          .order('created_at', ascending: false);
      return (res as List).map((e) => BillModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<List<BillItemModel>> getBillItems(String billId) async {
    try {
      final res = await _client
          .from('bill_items')
          .select()
          .eq('bill_id', billId);
      return (res as List).map((e) => BillItemModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> createBill(BillModel bill, List<BillItemModel> items) async {
    try {
      // Perform a multi-statement transaction write in Supabase.
      // Since supabase_flutter doesn't have local transaction API on clients,
      // we can perform sequential operations.
      // 1. Insert the parent bill
      await _client.from('bills').insert({
        'id': bill.id,
        'business_id': bill.businessId,
        'bill_number': bill.billNumber,
        'party_id': bill.partyId,
        'status': bill.status,
        'due_date': bill.dueDate.toIso8601String().split('T').first,
        'notes': bill.notes,
        'amount': bill.amount,
        'amount_paid': bill.amountPaid,
      });

      // 2. Insert line items
      if (items.isNotEmpty) {
        final itemsPayload = items.map((i) => {
          'id': i.id,
          'bill_id': i.billId,
          'quantity': i.quantity,
          'description': i.description,
          'unit_price': i.unitPrice,
        }).toList();
        
        await _client.from('bill_items').insert(itemsPayload);
      }
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> updateBillPaymentStatus(String billId, String status, double amountPaid) async {
    try {
      await _client.from('bills').update({
        'status': status,
        'amount_paid': amountPaid,
      }).eq('id', billId);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> updateBill(BillModel bill, List<BillItemModel> items) async {
    try {
      await _client.from('bills').update({
        'bill_number': bill.billNumber,
        'party_id': bill.partyId,
        'status': bill.status,
        'due_date': bill.dueDate.toIso8601String().split('T').first,
        'notes': bill.notes,
        'amount': bill.amount,
        'amount_paid': bill.amountPaid,
      }).eq('id', bill.id);

      // delete existing items
      await _client.from('bill_items').delete().eq('bill_id', bill.id);

      if (items.isNotEmpty) {
        final itemsPayload = items.map((i) => {
          'id': i.id,
          'bill_id': i.billId,
          'quantity': i.quantity,
          'description': i.description,
          'unit_price': i.unitPrice,
        }).toList();
        
        await _client.from('bill_items').insert(itemsPayload);
      }
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> softDeleteBill(String id) async {
    try {
      await _client.from('bills').update({
        'is_deleted': true,
      }).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
