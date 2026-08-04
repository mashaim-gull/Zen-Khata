// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BillItemModelImpl _$$BillItemModelImplFromJson(Map<String, dynamic> json) =>
    _$BillItemModelImpl(
      id: json['id'] as String,
      billId: json['bill_id'] as String,
      quantity: (json['quantity'] as num).toDouble(),
      description: json['description'] as String,
      unitPrice: (json['unit_price'] as num).toDouble(),
    );

Map<String, dynamic> _$$BillItemModelImplToJson(_$BillItemModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'bill_id': instance.billId,
      'quantity': instance.quantity,
      'description': instance.description,
      'unit_price': instance.unitPrice,
    };
