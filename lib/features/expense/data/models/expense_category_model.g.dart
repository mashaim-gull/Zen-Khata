// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense_category_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExpenseCategoryModelImpl _$$ExpenseCategoryModelImplFromJson(
        Map<String, dynamic> json) =>
    _$ExpenseCategoryModelImpl(
      id: json['id'] as String,
      businessId: json['business_id'] as String,
      name: json['name'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$ExpenseCategoryModelImplToJson(
        _$ExpenseCategoryModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'business_id': instance.businessId,
      'name': instance.name,
      'created_at': instance.createdAt.toIso8601String(),
    };
