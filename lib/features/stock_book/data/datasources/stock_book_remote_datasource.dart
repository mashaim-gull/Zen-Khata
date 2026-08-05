library;

import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/error/exceptions.dart';
import '../models/stock_item_model.dart';
import '../models/stock_movement_model.dart';

class StockBookRemoteDataSource {
  const StockBookRemoteDataSource(this._client);
  final SupabaseClient _client;

  Future<List<StockItemModel>> getStockItems(String businessId) async {
    try {
      final res = await _client
          .from('stock_items')
          .select()
          .eq('business_id', businessId)
          .eq('is_archived', false)
          .order('name', ascending: true);
      return (res as List).map((e) => StockItemModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<StockItemModel?> getStockItem(String itemId) async {
    try {
      final res = await _client
          .from('stock_items')
          .select()
          .eq('id', itemId)
          .maybeSingle();
      if (res == null) return null;
      return StockItemModel.fromJson(res);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> addStockItem({
    required String businessId,
    required String name,
    required String unit,
    required double openingStock,
    required double lowStockThreshold,
    double? costPrice,
    double? sellingPrice,
  }) async {
    try {
      await _client.from('stock_items').insert({
        'business_id': businessId,
        'name': name,
        'unit': unit,
        'opening_stock': openingStock,
        'current_stock': openingStock, // initialised to opening stock
        'low_stock_threshold': lowStockThreshold,
        'cost_price': costPrice,
        'selling_price': sellingPrice,
      });
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<List<StockMovementModel>> getItemMovements(String itemId) async {
    try {
      final res = await _client
          .from('stock_movements')
          .select()
          .eq('item_id', itemId)
          .eq('is_deleted', false)
          .order('entry_date', ascending: false)
          .order('created_at', ascending: false);
      return (res as List).map((e) => StockMovementModel.fromJson(e)).toList();
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  /// Inserts a stock movement and updates current_stock on the parent item.
  /// Two sequential calls — no Postgres trigger required.
  Future<void> addStockMovement({
    required String businessId,
    required String itemId,
    required String type,
    required double quantity,
    String? description,
    required DateTime entryDate,
  }) async {
    try {
      // 1. Insert the movement record.
      await _client.from('stock_movements').insert({
        'business_id': businessId,
        'item_id': itemId,
        'type': type,
        'quantity': quantity,
        'description': description,
        'source': 'manual',
        'entry_date': entryDate.toIso8601String().split('T').first,
      });

      // 2. Increment / decrement current_stock on the item.
      //    Supabase PostgREST supports atomic arithmetic via rpc or raw SQL;
      //    here we use a simple RPC-free approach: read then write.
      //    For single-user businesses this is safe without transactions.
      final itemRes = await _client
          .from('stock_items')
          .select('current_stock')
          .eq('id', itemId)
          .single();
      final current = (itemRes['current_stock'] as num).toDouble();
      final updated = type == 'in' ? current + quantity : current - quantity;
      await _client
          .from('stock_items')
          .update({'current_stock': updated})
          .eq('id', itemId);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> updateStockItem({
    required String id,
    required String name,
    required String unit,
    required double lowStockThreshold,
    double? costPrice,
    double? sellingPrice,
  }) async {
    try {
      await _client.from('stock_items').update({
        'name': name,
        'unit': unit,
        'low_stock_threshold': lowStockThreshold,
        'cost_price': costPrice,
        'selling_price': sellingPrice,
      }).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> softDeleteStockItem(String id) async {
    try {
      await _client.from('stock_items').update({'is_archived': true}).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> updateStockMovement({
    required String id,
    required String type,
    required double quantity,
    String? description,
    required DateTime entryDate,
  }) async {
    try {
      // 1. Fetch old movement to adjust stock
      final oldRes = await _client.from('stock_movements').select().eq('id', id).single();
      final oldQuantity = (oldRes['quantity'] as num).toDouble();
      final oldType = oldRes['type'] as String;
      final itemId = oldRes['item_id'] as String;

      // 2. Revert old stock
      final itemRes = await _client.from('stock_items').select('current_stock').eq('id', itemId).single();
      double currentStock = (itemRes['current_stock'] as num).toDouble();
      currentStock = oldType == 'in' ? currentStock - oldQuantity : currentStock + oldQuantity;

      // 3. Apply new stock
      currentStock = type == 'in' ? currentStock + quantity : currentStock - quantity;

      // 4. Update the item stock
      await _client.from('stock_items').update({'current_stock': currentStock}).eq('id', itemId);

      // 5. Update movement
      await _client.from('stock_movements').update({
        'type': type,
        'quantity': quantity,
        'description': description,
        'entry_date': entryDate.toIso8601String().split('T').first,
      }).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }

  Future<void> softDeleteStockMovement(String id) async {
    try {
      // 1. Fetch old movement to adjust stock
      final oldRes = await _client.from('stock_movements').select().eq('id', id).single();
      final oldQuantity = (oldRes['quantity'] as num).toDouble();
      final oldType = oldRes['type'] as String;
      final itemId = oldRes['item_id'] as String;

      // 2. Revert old stock
      final itemRes = await _client.from('stock_items').select('current_stock').eq('id', itemId).single();
      double currentStock = (itemRes['current_stock'] as num).toDouble();
      currentStock = oldType == 'in' ? currentStock - oldQuantity : currentStock + oldQuantity;

      // 3. Update the item stock
      await _client.from('stock_items').update({'current_stock': currentStock}).eq('id', itemId);

      // 4. Soft delete movement
      await _client.from('stock_movements').update({'is_deleted': true}).eq('id', id);
    } on PostgrestException catch (e) {
      throw ServerException(message: e.message);
    } catch (e) {
      throw ServerException(message: e.toString());
    }
  }
}
