// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bill_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BillModelImpl _$$BillModelImplFromJson(Map<String, dynamic> json) =>
    _$BillModelImpl(
      id: json['id'] as String,
      businessId: json['business_id'] as String,
      createdAt: DateTime.parse(json['created_at'] as String),
      billNumber: json['bill_number'] as String,
      partyId: json['party_id'] as String,
      status: json['status'] as String,
      dueDate: DateTime.parse(json['due_date'] as String),
      notes: json['notes'] as String?,
      amount: (json['amount'] as num).toDouble(),
      amountPaid: (json['amount_paid'] as num).toDouble(),
      isDeleted: json['is_deleted'] as bool,
    );

Map<String, dynamic> _$$BillModelImplToJson(_$BillModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'business_id': instance.businessId,
      'created_at': instance.createdAt.toIso8601String(),
      'bill_number': instance.billNumber,
      'party_id': instance.partyId,
      'status': instance.status,
      'due_date': instance.dueDate.toIso8601String(),
      'notes': instance.notes,
      'amount': instance.amount,
      'amount_paid': instance.amountPaid,
      'is_deleted': instance.isDeleted,
    };
