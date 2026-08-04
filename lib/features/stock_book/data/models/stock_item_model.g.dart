// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StockItemModelImpl _$$StockItemModelImplFromJson(Map<String, dynamic> json) =>
    _$StockItemModelImpl(
      id: json['id'] as String,
      businessId: json['business_id'] as String,
      name: json['name'] as String,
      unit: json['unit'] as String,
      openingStock: (json['opening_stock'] as num).toDouble(),
      currentStock: (json['current_stock'] as num).toDouble(),
      lowStockThreshold: (json['low_stock_threshold'] as num).toDouble(),
      costPrice: (json['cost_price'] as num?)?.toDouble(),
      sellingPrice: (json['selling_price'] as num?)?.toDouble(),
      isArchived: json['is_archived'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$StockItemModelImplToJson(
        _$StockItemModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'business_id': instance.businessId,
      'name': instance.name,
      'unit': instance.unit,
      'opening_stock': instance.openingStock,
      'current_stock': instance.currentStock,
      'low_stock_threshold': instance.lowStockThreshold,
      'cost_price': instance.costPrice,
      'selling_price': instance.sellingPrice,
      'is_archived': instance.isArchived,
      'created_at': instance.createdAt.toIso8601String(),
    };
