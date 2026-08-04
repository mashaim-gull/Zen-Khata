library;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../party/presentation/providers/business_provider.dart';
import '../../domain/entities/stock_item_entity.dart';
import 'stock_book_repository_provider.dart';

part 'stock_item_list_provider.g.dart';

@riverpod
class StockItemList extends _$StockItemList {
  @override
  Future<List<StockItemEntity>> build() async {
    final businessId = await ref.watch(businessProvider.future);
    if (businessId == null) return [];
    final repo = ref.watch(stockBookRepositoryProvider);
    return repo.getStockItems(businessId);
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}
