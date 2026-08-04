// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_movement_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StockMovementModelImpl _$$StockMovementModelImplFromJson(
        Map<String, dynamic> json) =>
    _$StockMovementModelImpl(
      id: json['id'] as String,
      businessId: json['business_id'] as String,
      itemId: json['item_id'] as String,
      type: json['type'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      description: json['description'] as String?,
      source: json['source'] as String,
      entryDate: DateTime.parse(json['entry_date'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      isDeleted: json['is_deleted'] as bool,
    );

Map<String, dynamic> _$$StockMovementModelImplToJson(
        _$StockMovementModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'business_id': instance.businessId,
      'item_id': instance.itemId,
      'type': instance.type,
      'quantity': instance.quantity,
      'description': instance.description,
      'source': instance.source,
      'entry_date': instance.entryDate.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'is_deleted': instance.isDeleted,
    };
