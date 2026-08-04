// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_entry_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CashEntryModelImpl _$$CashEntryModelImplFromJson(Map<String, dynamic> json) =>
    _$CashEntryModelImpl(
      id: json['id'] as String,
      businessId: json['business_id'] as String,
      type: json['type'] as String,
      amount: (json['amount'] as num).toDouble(),
      category: json['category'] as String,
      description: json['description'] as String?,
      imagePath: json['image_path'] as String?,
      entryDate: DateTime.parse(json['entry_date'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      isDeleted: json['is_deleted'] as bool,
    );

Map<String, dynamic> _$$CashEntryModelImplToJson(
        _$CashEntryModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'business_id': instance.businessId,
      'type': instance.type,
      'amount': instance.amount,
      'category': instance.category,
      'description': instance.description,
      'image_path': instance.imagePath,
      'entry_date': instance.entryDate.toIso8601String(),
      'created_at': instance.createdAt.toIso8601String(),
      'is_deleted': instance.isDeleted,
    };
