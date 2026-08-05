library;

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/error/failures.dart';
import '../../../party/presentation/providers/business_provider.dart';
import 'stock_book_repository_provider.dart';
import 'stock_item_list_provider.dart';
import 'stock_item_movements_provider.dart';

part 'stock_book_action_provider.g.dart';

@Riverpod(keepAlive: true)
class StockBookAction extends _$StockBookAction {
  @override
  FutureOr<void> build() {}

  Future<Failure?> addStockItem({
    required String name,
    required String unit,
    required double openingStock,
    required double lowStockThreshold,
    double? costPrice,
    double? sellingPrice,
  }) async {
    state = const AsyncLoading();

    final businessId = await ref.read(businessProvider.future);
    if (businessId == null) {
      state = AsyncError('Business not found', StackTrace.current);
      return const DatabaseFailure(message: 'Business not found');
    }

    final repo = ref.read(stockBookRepositoryProvider);
    final failure = await repo.addStockItem(
      businessId: businessId,
      name: name,
      unit: unit,
      openingStock: openingStock,
      lowStockThreshold: lowStockThreshold,
      costPrice: costPrice,
      sellingPrice: sellingPrice,
    );

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(stockItemListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> addStockMovement({
    required String itemId,
    required String type,
    required double quantity,
    String? description,
    required DateTime entryDate,
  }) async {
    state = const AsyncLoading();

    final businessId = await ref.read(businessProvider.future);
    if (businessId == null) {
      state = AsyncError('Business not found', StackTrace.current);
      return const DatabaseFailure(message: 'Business not found');
    }

    final repo = ref.read(stockBookRepositoryProvider);
    final failure = await repo.addStockMovement(
      businessId: businessId,
      itemId: itemId,
      type: type,
      quantity: quantity,
      description: description,
      entryDate: entryDate,
    );

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    // Refresh both movements (for detail) and item list (for current_stock).
    ref.read(stockItemMovementsProvider(itemId).notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> updateStockItem({
    required String id,
    required String name,
    required String unit,
    required double lowStockThreshold,
    double? costPrice,
    double? sellingPrice,
  }) async {
    state = const AsyncLoading();
    final repo = ref.read(stockBookRepositoryProvider);
    final failure = await repo.updateStockItem(
      id: id,
      name: name,
      unit: unit,
      lowStockThreshold: lowStockThreshold,
      costPrice: costPrice,
      sellingPrice: sellingPrice,
    );

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(stockItemListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> softDeleteStockItem(String id) async {
    state = const AsyncLoading();
    final repo = ref.read(stockBookRepositoryProvider);
    final failure = await repo.softDeleteStockItem(id);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(stockItemListProvider.notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> updateStockMovement({
    required String itemId,
    required String movementId,
    required String type,
    required double quantity,
    String? description,
    required DateTime entryDate,
  }) async {
    state = const AsyncLoading();
    final repo = ref.read(stockBookRepositoryProvider);
    final failure = await repo.updateStockMovement(
      id: movementId,
      type: type,
      quantity: quantity,
      description: description,
      entryDate: entryDate,
    );

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(stockItemMovementsProvider(itemId).notifier).refresh();
    state = const AsyncData(null);
    return null;
  }

  Future<Failure?> softDeleteStockMovement({
    required String itemId,
    required String movementId,
  }) async {
    state = const AsyncLoading();
    final repo = ref.read(stockBookRepositoryProvider);
    final failure = await repo.softDeleteStockMovement(movementId);

    if (failure != null) {
      state = AsyncError(failure.message, StackTrace.current);
      return failure;
    }

    ref.read(stockItemMovementsProvider(itemId).notifier).refresh();
    state = const AsyncData(null);
    return null;
  }
}
