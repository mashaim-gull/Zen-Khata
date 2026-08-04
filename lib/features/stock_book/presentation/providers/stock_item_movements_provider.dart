library;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/entities/stock_item_entity.dart';
import '../../domain/entities/stock_movement_entity.dart';
import 'stock_book_repository_provider.dart';
import 'stock_item_list_provider.dart';

part 'stock_item_movements_provider.g.dart';

@riverpod
class StockItemMovements extends _$StockItemMovements {
  @override
  Future<List<StockMovementEntity>> build(String itemId) async {
    final repo = ref.watch(stockBookRepositoryProvider);
    return repo.getItemMovements(itemId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
    ref.invalidate(stockItemListProvider); // refresh list so current_stock updates
  }
}

@riverpod
Future<StockItemEntity?> currentStockItem(Ref ref, String itemId) async {
  final repo = ref.watch(stockBookRepositoryProvider);
  return repo.getStockItem(itemId);
}
