// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'party_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PartyModelImpl _$$PartyModelImplFromJson(Map<String, dynamic> json) =>
    _$PartyModelImpl(
      id: json['id'] as String,
      businessId: json['business_id'] as String,
      type: json['type'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String?,
      openingBalance: (json['opening_balance'] as num).toDouble(),
      balance: (json['balance'] as num).toDouble(),
      isArchived: json['is_archived'] as bool,
      createdAt: DateTime.parse(json['created_at'] as String),
    );

Map<String, dynamic> _$$PartyModelImplToJson(_$PartyModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'business_id': instance.businessId,
      'type': instance.type,
      'name': instance.name,
      'phone': instance.phone,
      'opening_balance': instance.openingBalance,
      'balance': instance.balance,
      'is_archived': instance.isArchived,
      'created_at': instance.createdAt.toIso8601String(),
    };
