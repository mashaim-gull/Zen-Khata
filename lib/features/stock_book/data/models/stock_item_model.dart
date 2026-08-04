// ignore_for_file: invalid_annotation_target
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/stock_item_entity.dart';

part 'stock_item_model.freezed.dart';
part 'stock_item_model.g.dart';

@freezed
class StockItemModel with _$StockItemModel {
  const factory StockItemModel({
    required String id,
    @JsonKey(name: 'business_id') required String businessId,
    required String name,
    required String unit,
    @JsonKey(name: 'opening_stock') required double openingStock,
    @JsonKey(name: 'current_stock') required double currentStock,
    @JsonKey(name: 'low_stock_threshold') required double lowStockThreshold,
    @JsonKey(name: 'cost_price') double? costPrice,
    @JsonKey(name: 'selling_price') double? sellingPrice,
    @JsonKey(name: 'is_archived') required bool isArchived,
    @JsonKey(name: 'created_at') required DateTime createdAt,
  }) = _StockItemModel;

  factory StockItemModel.fromJson(Map<String, dynamic> json) =>
      _$StockItemModelFromJson(json);

  const StockItemModel._();

  StockItemEntity toEntity() => StockItemEntity(
        id: id,
        businessId: businessId,
        name: name,
        unit: unit,
        openingStock: openingStock,
        currentStock: currentStock,
        lowStockThreshold: lowStockThreshold,
        costPrice: costPrice,
        sellingPrice: sellingPrice,
        isArchived: isArchived,
        createdAt: createdAt,
      );
}
