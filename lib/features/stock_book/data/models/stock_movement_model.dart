// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/stock_movement_entity.dart';

part 'stock_movement_model.freezed.dart';
part 'stock_movement_model.g.dart';

@freezed
class StockMovementModel with _$StockMovementModel {
  const factory StockMovementModel({
    required String id,
    @JsonKey(name: 'business_id') required String businessId,
    @JsonKey(name: 'item_id') required String itemId,
    required String type,
    required double quantity,
    String? description,
    required String source,
    @JsonKey(name: 'entry_date') required DateTime entryDate,
    @JsonKey(name: 'created_at') required DateTime createdAt,
    @JsonKey(name: 'is_deleted') required bool isDeleted,
  }) = _StockMovementModel;

  factory StockMovementModel.fromJson(Map<String, dynamic> json) =>
      _$StockMovementModelFromJson(json);

  const StockMovementModel._();

  StockMovementEntity toEntity() => StockMovementEntity(
        id: id,
        businessId: businessId,
        itemId: itemId,
        type: type,
        quantity: quantity,
        description: description,
        source: source,
        entryDate: entryDate,
        createdAt: createdAt,
        isDeleted: isDeleted,
      );
}
