library;

import '../../../../core/error/failures.dart';
import '../entities/stock_item_entity.dart';
import '../entities/stock_movement_entity.dart';

abstract class StockBookRepository {
  Future<List<StockItemEntity>> getStockItems(String businessId);
  Future<StockItemEntity?> getStockItem(String itemId);
  Future<Failure?> addStockItem({
    required String businessId,
    required String name,
    required String unit,
    required double openingStock,
    required double lowStockThreshold,
    double? costPrice,
    double? sellingPrice,
  });

  Future<List<StockMovementEntity>> getItemMovements(String itemId);

  Future<Failure?> addStockMovement({
    required String businessId,
    required String itemId,
    required String type,
    required double quantity,
    String? description,
    required DateTime entryDate,
  });
  Future<Failure?> updateStockItem({
    required String id,
    required String name,
    required String unit,
    required double lowStockThreshold,
    double? costPrice,
    double? sellingPrice,
  });

  Future<Failure?> softDeleteStockItem(String id);

  Future<Failure?> updateStockMovement({
    required String id,
    required String type,
    required double quantity,
    String? description,
    required DateTime entryDate,
  });

  Future<Failure?> softDeleteStockMovement(String id);
}
