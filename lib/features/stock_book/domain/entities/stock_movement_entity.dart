library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_movement_entity.freezed.dart';

@freezed
class StockMovementEntity with _$StockMovementEntity {
  const factory StockMovementEntity({
    required String id,
    required String businessId,
    required String itemId,
    required String type, // 'in' | 'out'
    required double quantity,
    String? description,
    required String source,
    required DateTime entryDate,
    required DateTime createdAt,
    required bool isDeleted,
  }) = _StockMovementEntity;
}
