library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_item_entity.freezed.dart';

@freezed
class StockItemEntity with _$StockItemEntity {
  const factory StockItemEntity({
    required String id,
    required String businessId,
    required String name,
    required String unit,
    required double openingStock,
    required double currentStock,
    required double lowStockThreshold,
    double? costPrice,
    double? sellingPrice,
    required bool isArchived,
    required DateTime createdAt,
  }) = _StockItemEntity;
}
